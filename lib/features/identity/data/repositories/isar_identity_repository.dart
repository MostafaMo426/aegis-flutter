import 'package:isar/isar.dart';


import '../../../../core/error/result.dart';
import '../../domain/entities/identity_entities.dart';
import '../../domain/entities/identity_snapshot.dart';
import '../../domain/repositories/identity_repository.dart';
import '../models/alter_ego_model.dart';
import '../models/identity_snapshot_model.dart';
import '../models/non_negotiable_model.dart';


class IsarIdentityRepository implements IdentityRepository {
  const IsarIdentityRepository(this._isar);

  final Isar _isar;

  @override
  Future<Result<AlterEgo?>> getAlterEgo() async {
    try {
      final model = await _isar.alterEgoModels.get(1);
      return Result.success(model == null ? null : AlterEgoMapper.toEntity(model));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load AlterEgo: $e'));
    }
  }

  @override
  Future<Result<AlterEgo>> saveAlterEgo(AlterEgo alterEgo) async {
    try {
      final model = AlterEgoMapper.toModel(alterEgo);
      await _isar.writeTxn(() => _isar.alterEgoModels.put(model));
      return Result.success(alterEgo);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to save AlterEgo: $e'));
    }
  }

  @override
  Future<Result<List<NonNegotiable>>> getActiveNonNegotiables() async {
    try {
      final models = await _isar.nonNegotiableModels.filter().activeEqualTo(true).findAll();
      return Result.success(models.map(NonNegotiableMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load non-negotiables: $e'));
    }
  }

  @override
  Future<Result<NonNegotiable>> createNonNegotiable(NonNegotiable nonNegotiable) async {
    try {
      final model = NonNegotiableMapper.toModel(nonNegotiable);
      await _isar.writeTxn(() => _isar.nonNegotiableModels.put(model));
      return Result.success(nonNegotiable);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to create non-negotiable: $e'));
    }
  }

  @override
  Future<Result<NonNegotiableViolation>> logViolation(NonNegotiableViolation violation) async {
    try {
      final model = NonNegotiableViolationMapper.toModel(violation);
      await _isar.writeTxn(() => _isar.nonNegotiableViolationModels.put(model));
      return Result.success(violation);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to log violation: $e'));
    }
  }

  @override
  Future<Result<int?>> getCurrentStreakDays(String nonNegotiableId, DateTime createdAt) async {
    try {
      final mostRecent = await _isar.nonNegotiableViolationModels
          .filter()
          .nonNegotiableUuidEqualTo(nonNegotiableId)
          .sortByTimestampDesc()
          .findFirst();

      final since = mostRecent?.timestamp ?? createdAt;
      final days = DateTime.now().difference(since).inDays;
      return Result.success(days);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to compute streak: $e'));
    }
  }

  @override
  Future<Result<IdentitySnapshot>> saveIdentitySnapshot(IdentitySnapshot snapshot) async {
    try {
      final model = IdentitySnapshotMapper.toModel(snapshot);
      await _isar.writeTxn(() => _isar.identitySnapshotModels.put(model));
      return Result.success(snapshot);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to save identity snapshot: $e'));
    }
  }

  @override
  Future<Result<IdentitySnapshot?>> getLatestIdentitySnapshot() async {
    try {
      final model =
          await _isar.identitySnapshotModels.where().sortByTimestampDesc().findFirst();
      return Result.success(model == null ? null : IdentitySnapshotMapper.toEntity(model));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load latest identity snapshot: $e'));
    }
  }

  @override
  Future<Result<List<IdentitySnapshot>>> getIdentitySnapshotsSince(DateTime since) async {
    try {
      final models = await _isar.identitySnapshotModels
          .filter()
          .timestampGreaterThan(since)
          .sortByTimestamp()
          .findAll();
      return Result.success(models.map(IdentitySnapshotMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load identity snapshots: $e'));
    }
  }
}
