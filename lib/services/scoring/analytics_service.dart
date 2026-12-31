import 'package:uuid/uuid.dart';

import '../../core/error/result.dart';
import '../../features/analytics/domain/entities/aggregate_bucket.dart';
import '../../features/analytics/domain/entities/analytics_snapshot.dart';
import '../../features/analytics/domain/repositories/analytics_repository.dart';
import '../../features/awareness/domain/entities/awareness_entities.dart';
import '../../features/awareness/domain/repositories/awareness_repository.dart';

const _uuid = Uuid();

/// Real implementation of the Analytics Generation Pipeline's Day-level
/// aggregation, scoped per the Smallest Possible MVP specification: today's
/// bucket is always computed live from raw AppSessions (never trusted from
/// a stale stored value), while a past, fully-elapsed day is computed once
/// and then persisted as `finalized`, with an AnalyticsSnapshot generated
/// from it -- this is the piece [runDailyAggregation] adds, called by
/// AggregationWorker so it runs without the Dashboard ever being open.
class AnalyticsService {
  const AnalyticsService({
    required AwarenessRepository awarenessRepository,
    required AnalyticsRepository analyticsRepository,
  })  : _awarenessRepository = awarenessRepository,
        _analyticsRepository = analyticsRepository;

  final AwarenessRepository _awarenessRepository;
  final AnalyticsRepository _analyticsRepository;

  /// Computes today's bucket live -- always fresh, never persisted as
  /// finalized since "today" is still accumulating.
  Future<Result<AggregateBucket>> computeTodayLive() async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    return _computeBucketForRange(startOfDay, now.add(const Duration(days: 1)), finalized: false);
  }

  /// Returns a past day's bucket, computing and persisting it as finalized
  /// on first request, then reading the stored value on every subsequent
  /// call -- the concrete "compute once, then trust it" behavior Decision
  /// 7 describes for any period that has fully elapsed.
  Future<Result<AggregateBucket>> getOrComputeFinalizedDay(DateTime date) async {
    final existing = await _analyticsRepository.getFinalizedDayBucket(date);
    if (existing.isFailure) {
      return Result.failure(existing.failure);
    }
    if (existing.data != null) {
      return Result.success(existing.data!);
    }

    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    final computed = await _computeBucketForRange(startOfDay, endOfDay, finalized: true);
    if (computed.isFailure) {
      return computed;
    }
    return _analyticsRepository.saveFinalizedBucket(computed.data);
  }

  /// Generates and persists the AnalyticsSnapshot derived from a finalized
  /// bucket -- honestly scoped to Mission/Drift scores only, per
  /// AnalyticsSnapshot's own documented limitation.
  Future<Result<AnalyticsSnapshot>> generateSnapshotForBucket(AggregateBucket bucket) async {
    final total = bucket.totalTrackedMinutes;

    final missionScore = total == 0 ? 0.0 : (bucket.missionMinutes / total * 100).clamp(0.0, 100.0);
    final driftScore =
        total == 0 ? 100.0 : (100 - (bucket.driftMinutes / total * 100)).clamp(0.0, 100.0);

    final snapshot = AnalyticsSnapshot(
      id: _uuid.v4(),
      date: bucket.periodStart,
      missionScore: missionScore,
      driftScore: driftScore,
      totalTrackedMinutes: total,
      sourceBucketId: bucket.id,
      createdAt: DateTime.now(),
    );

    return _analyticsRepository.saveSnapshot(snapshot);
  }

  /// The real entry point AggregationWorker calls. Finds every day between
  /// the most recently finalized snapshot (exclusive) and yesterday
  /// (inclusive), finalizing and snapshotting each in order -- this is
  /// the actual catch-up mechanism: if the worker hasn't run in several
  /// days (device off, app killed, etc.), it backfills every missed day
  /// rather than silently only handling the most recent one.
  ///
  /// On a fresh install with no prior snapshot at all, backfill is
  /// deliberately capped at 13 months back (matching the Security
  /// Specification's own hot-window default) rather than scanning for an
  /// arbitrarily distant "first ever" AppSession, which could mean an
  /// unbounded, surprising amount of work on a worker's very first run.
  Future<Result<int>> runDailyAggregation() async {
    final now = DateTime.now();
    final yesterday = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 1));

    final recentSnapshots = await _analyticsRepository.getSnapshotsSince(
      now.subtract(const Duration(days: 400)),
    );
    if (recentSnapshots.isFailure) {
      return Result.failure(recentSnapshots.failure);
    }

    DateTime startDate;
    if (recentSnapshots.data.isEmpty) {
      startDate = yesterday.subtract(const Duration(days: 395));
    } else {
      final mostRecent = recentSnapshots.data
          .map((s) => s.date)
          .reduce((a, b) => a.isAfter(b) ? a : b);
      startDate = mostRecent.add(const Duration(days: 1));
    }

    if (startDate.isAfter(yesterday)) {
      // Already fully caught up -- nothing to do this run, a real and
      // common outcome, not an error.
      return Result.success(0);
    }

    var processedCount = 0;
    var cursor = startDate;
    while (!cursor.isAfter(yesterday)) {
      final bucketResult = await getOrComputeFinalizedDay(cursor);
      if (bucketResult.isFailure) {
        // Stop at the first failure rather than skip a day silently --
        // the next run will retry from this same day forward, since
        // nothing was marked processed for it.
        return Result.failure(bucketResult.failure);
      }

      final snapshotResult = await generateSnapshotForBucket(bucketResult.data);
      if (snapshotResult.isFailure) {
        return Result.failure(snapshotResult.failure);
      }

      processedCount++;
      cursor = cursor.add(const Duration(days: 1));
    }

    return Result.success(processedCount);
  }

  Future<Result<AggregateBucket>> _computeBucketForRange(
    DateTime start,
    DateTime end, {
    required bool finalized,
  }) async {
    final sessionsResult = await _awarenessRepository.getSessionsSince(start);
    if (sessionsResult.isFailure) {
      return Result.failure(sessionsResult.failure);
    }

    final sessions = sessionsResult.data.where(
      (s) => s.startTime.isBefore(end),
    );

    var missionSeconds = 0;
    var driftSeconds = 0;
    var recoverySeconds = 0;
    var neutralSeconds = 0;
    var eventCount = 0;

    for (final session in sessions) {
      final effectiveEnd = session.endTime ?? DateTime.now();
      final clampedEnd = effectiveEnd.isAfter(end) ? end : effectiveEnd;
      final seconds = clampedEnd.difference(session.startTime).inSeconds.clamp(0, 999999);
      eventCount++;

      switch (session.category) {
        case AppCategory.mission:
          missionSeconds += seconds;
        case AppCategory.drift:
          driftSeconds += seconds;
        case AppCategory.recovery:
          recoverySeconds += seconds;
        case AppCategory.neutral:
          neutralSeconds += seconds;
      }
    }

    final bucket = AggregateBucket(
      id: _uuid.v4(),
      periodStart: DateTime(start.year, start.month, start.day),
      periodEnd: end,
      missionMinutes: missionSeconds ~/ 60,
      driftMinutes: driftSeconds ~/ 60,
      recoveryMinutes: recoverySeconds ~/ 60,
      neutralMinutes: neutralSeconds ~/ 60,
      eventCount: eventCount,
      finalized: finalized,
    );

    return Result.success(bucket);
  }
}
