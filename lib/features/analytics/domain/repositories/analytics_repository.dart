import '../../../../core/error/result.dart';
import '../entities/aggregate_bucket.dart';
import '../entities/analytics_snapshot.dart';

abstract interface class AnalyticsRepository {
  /// Fetches a previously-finalized Day bucket for the given date, if one
  /// exists. Returns null (not a failure) if no bucket has been persisted
  /// for that day yet.
  Future<Result<AggregateBucket?>> getFinalizedDayBucket(DateTime date);

  /// Persists a bucket -- used to store yesterday's (now-finalizable) day
  /// once it's fully over, per Decision 7's incremental model. Today's own
  /// bucket is intentionally never written here in this MVP slice; it's
  /// always recomputed live by AnalyticsService instead.
  Future<Result<AggregateBucket>> saveFinalizedBucket(AggregateBucket bucket);

  Future<Result<List<AggregateBucket>>> getBucketsSince(DateTime since);

  Future<Result<AnalyticsSnapshot?>> getSnapshotForDate(DateTime date);

  Future<Result<AnalyticsSnapshot>> saveSnapshot(AnalyticsSnapshot snapshot);

  Future<Result<List<AnalyticsSnapshot>>> getSnapshotsSince(DateTime since);
}
