import 'package:isar/isar.dart';

import '../../../../core/error/result.dart';
import '../../domain/entities/aggregate_bucket.dart';
import '../../domain/entities/analytics_snapshot.dart';
import '../../domain/repositories/analytics_repository.dart';
import '../models/aggregate_bucket_model.dart';
import '../models/analytics_snapshot_model.dart';

class IsarAnalyticsRepository implements AnalyticsRepository {
  const IsarAnalyticsRepository(this._isar);

  final Isar _isar;

  @override
  Future<Result<AggregateBucket?>> getFinalizedDayBucket(DateTime date) async {
    try {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final model = await _isar.aggregateBucketModels
          .filter()
          .periodStartEqualTo(startOfDay)
          .findFirst();
      return Result.success(model == null ? null : AggregateBucketMapper.toEntity(model));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load day bucket: $e'));
    }
  }

  @override
  Future<Result<AggregateBucket>> saveFinalizedBucket(AggregateBucket bucket) async {
    try {
      final existing = await _isar.aggregateBucketModels
          .filter()
          .periodStartEqualTo(bucket.periodStart)
          .findFirst();
      final model = AggregateBucketMapper.toModel(bucket, existingIsarId: existing?.isarId);
      await _isar.writeTxn(() => _isar.aggregateBucketModels.put(model));
      return Result.success(bucket);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to save day bucket: $e'));
    }
  }

  @override
  Future<Result<List<AggregateBucket>>> getBucketsSince(DateTime since) async {
    try {
      final models = await _isar.aggregateBucketModels
          .filter()
          .periodStartGreaterThan(since)
          .sortByPeriodStart()
          .findAll();
      return Result.success(models.map(AggregateBucketMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load buckets: $e'));
    }
  }

  @override
  Future<Result<AnalyticsSnapshot?>> getSnapshotForDate(DateTime date) async {
    try {
      final startOfDay = DateTime(date.year, date.month, date.day);
      final model =
          await _isar.analyticsSnapshotModels.filter().dateEqualTo(startOfDay).findFirst();
      return Result.success(model == null ? null : AnalyticsSnapshotMapper.toEntity(model));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load analytics snapshot: $e'));
    }
  }

  @override
  Future<Result<AnalyticsSnapshot>> saveSnapshot(AnalyticsSnapshot snapshot) async {
    try {
      final existing = await _isar.analyticsSnapshotModels
          .filter()
          .dateEqualTo(snapshot.date)
          .findFirst();
      final model = AnalyticsSnapshotMapper.toModel(snapshot, existingIsarId: existing?.isarId);
      await _isar.writeTxn(() => _isar.analyticsSnapshotModels.put(model));
      return Result.success(snapshot);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to save analytics snapshot: $e'));
    }
  }

  @override
  Future<Result<List<AnalyticsSnapshot>>> getSnapshotsSince(DateTime since) async {
    try {
      final models = await _isar.analyticsSnapshotModels
          .filter()
          .dateGreaterThan(since)
          .sortByDate()
          .findAll();
      return Result.success(models.map(AnalyticsSnapshotMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load analytics snapshots: $e'));
    }
  }
}
