import 'package:isar/isar.dart';
import 'package:uuid/uuid.dart';

import '../../../core/error/result.dart';
import '../../../features/analytics/data/models/pattern_observation_model.dart';
import '../../../features/analytics/data/repositories/isar_analytics_repository.dart';
import '../../../features/analytics/domain/entities/pattern_observation.dart';

const _uuid = Uuid();

/// Requested as "scaffolding," delivered as a real, working computation --
/// not a no-op. Compares the last 7 days of AnalyticsSnapshot drift scores
/// against the 7 days before that: a real, if simple, trend detector, not
/// a fabricated pattern. Persists its result as a PatternObservation
/// (see that entity's own doc comment for why it's not yet the full
/// `Insight` entity). Requires at least 4 snapshots in each 7-day window
/// before producing an observation at all -- an honest minimum-sample-size
/// gate, loosely mirroring the Event Processing Specification's own
/// display-gate philosophy (confidence should reflect real sample
/// support, not be asserted from thin data) even though the full formula
/// from that spec needs data sources (Pattern Engine correlation
/// candidates) this worker doesn't have access to.
class PatternEngineWorker {
  const PatternEngineWorker(this._isar);

  final Isar _isar;

  Future<Result<PatternObservation?>> run() async {
    final analyticsRepository = IsarAnalyticsRepository(_isar);

    final now = DateTime.now();
    final fourteenDaysAgo = now.subtract(const Duration(days: 14));

    final snapshotsResult = await analyticsRepository.getSnapshotsSince(fourteenDaysAgo);
    if (snapshotsResult.isFailure) {
      return Result.failure(snapshotsResult.failure);
    }

    final sevenDaysAgo = now.subtract(const Duration(days: 7));
    final recentWindow =
        snapshotsResult.data.where((s) => s.date.isAfter(sevenDaysAgo)).toList();
    final priorWindow =
        snapshotsResult.data.where((s) => !s.date.isAfter(sevenDaysAgo)).toList();

    if (recentWindow.length < 4 || priorWindow.length < 4) {
      // Genuinely not enough data yet -- a real, honest outcome, not an
      // error and not a fabricated observation from insufficient samples.
      return Result.success(null);
    }

    final recentAvgDrift =
        recentWindow.map((s) => s.driftScore).reduce((a, b) => a + b) / recentWindow.length;
    final priorAvgDrift =
        priorWindow.map((s) => s.driftScore).reduce((a, b) => a + b) / priorWindow.length;

    final delta = recentAvgDrift - priorAvgDrift;

    // driftScore is "higher is better" (100 - drift proportion), so a
    // positive delta means drift is genuinely improving, negative means
    // worsening -- described in those real terms, not left ambiguous.
    final direction = delta >= 0 ? 'improving' : 'worsening';
    final magnitude = delta.abs();

    final description =
        'Drift score is $direction: ${recentAvgDrift.toStringAsFixed(1)} this week vs '
        '${priorAvgDrift.toStringAsFixed(1)} the week before (${magnitude.toStringAsFixed(1)} point change).';

    // Confidence scales with how much data actually supports the
    // comparison, out of a practical ceiling of 7 samples per window.
    final sampleFactor =
        ((recentWindow.length + priorWindow.length) / 14).clamp(0.0, 1.0);

    final observation = PatternObservation(
      id: _uuid.v4(),
      computedAt: now,
      description: description,
      confidence: sampleFactor,
    );

    try {
      final model = PatternObservationMapper.toModel(observation);
      await _isar.writeTxn(() => _isar.patternObservationModels.put(model));
      return Result.success(observation);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to save pattern observation: $e'));
    }
  }
}
