import 'package:isar/isar.dart';

import '../../../../core/error/result.dart';
import '../../domain/entities/mission.dart';
import '../../domain/entities/objective.dart';
import '../../domain/repositories/mission_repository.dart';
import '../models/mission_model.dart';
import '../models/objective_model.dart';

class IsarMissionRepository implements MissionRepository {
  const IsarMissionRepository(this._isar);

  final Isar _isar;

  @override
  Future<Result<List<Mission>>> getAll() async {
    try {
      final models = await _isar.missionModels.where().sortByPriorityDesc().findAll();
      return Result.success(models.map(MissionMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load missions: $e'));
    }
  }

  @override
  Future<Result<Mission>> getById(String id) async {
    try {
      final model = await _isar.missionModels.filter().uuidEqualTo(id).findFirst();
      if (model == null) {
        return Result.failure(NotFoundFailure('Mission $id not found.'));
      }
      return Result.success(MissionMapper.toEntity(model));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load mission: $e'));
    }
  }

  @override
  Future<Result<Mission>> create(Mission mission) async {
    try {
      final model = MissionMapper.toModel(mission);
      await _isar.writeTxn(() => _isar.missionModels.put(model));
      return Result.success(mission);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to create mission: $e'));
    }
  }

  @override
  Future<Result<Mission>> update(Mission mission) async {
    try {
      final existing = await _isar.missionModels.filter().uuidEqualTo(mission.id).findFirst();
      final model = MissionMapper.toModel(mission, existingIsarId: existing?.isarId);
      await _isar.writeTxn(() => _isar.missionModels.put(model));
      return Result.success(mission);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to update mission: $e'));
    }
  }

  @override
  Future<Result<void>> delete(String id) async {
    try {
      await _isar.writeTxn(() async {
        final model = await _isar.missionModels.filter().uuidEqualTo(id).findFirst();
        if (model != null) {
          await _isar.missionModels.delete(model.isarId);
        }
      });
      return Result.success(null);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to delete mission: $e'));
    }
  }

  @override
  Future<Result<List<Objective>>> getObjectivesForMission(String missionId) async {
    try {
      final models =
          await _isar.objectiveModels.filter().missionUuidEqualTo(missionId).findAll();
      return Result.success(models.map(ObjectiveMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load objectives: $e'));
    }
  }

  @override
  Future<Result<Objective>> createObjective(Objective objective) async {
    try {
      final model = ObjectiveMapper.toModel(objective);
      await _isar.writeTxn(() => _isar.objectiveModels.put(model));
      return Result.success(objective);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to create objective: $e'));
    }
  }

  @override
  Future<Result<Objective>> updateObjective(Objective objective) async {
    try {
      final existing =
          await _isar.objectiveModels.filter().uuidEqualTo(objective.id).findFirst();
      final model = ObjectiveMapper.toModel(objective, existingIsarId: existing?.isarId);
      await _isar.writeTxn(() => _isar.objectiveModels.put(model));
      return Result.success(objective);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to update objective: $e'));
    }
  }
}
