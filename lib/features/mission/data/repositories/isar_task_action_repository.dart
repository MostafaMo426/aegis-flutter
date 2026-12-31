import 'package:isar/isar.dart';

import '../../../../core/error/result.dart';
import '../../domain/entities/objective.dart';
import '../../domain/repositories/task_action_repository.dart';
import '../models/objective_model.dart';

class IsarTaskActionRepository implements TaskActionRepository {
  const IsarTaskActionRepository(this._isar);

  final Isar _isar;

  @override
  Future<Result<List<TaskAction>>> getForObjective(String objectiveId) async {
    try {
      final models =
          await _isar.taskActionModels.filter().objectiveUuidEqualTo(objectiveId).findAll();
      return Result.success(models.map(TaskActionMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load actions: $e'));
    }
  }

  @override
  Future<Result<List<TaskAction>>> getDueToday() async {
    try {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));
      final models = await _isar.taskActionModels
          .filter()
          .doneEqualTo(false)
          .dueDateBetween(startOfDay, endOfDay)
          .findAll();
      return Result.success(models.map(TaskActionMapper.toEntity).toList());
    } catch (e) {
      return Result.failure(CacheFailure('Failed to load actions due today: $e'));
    }
  }

  @override
  Future<Result<TaskAction>> create(TaskAction action) async {
    try {
      final model = TaskActionMapper.toModel(action);
      await _isar.writeTxn(() => _isar.taskActionModels.put(model));
      return Result.success(action);
    } catch (e) {
      return Result.failure(CacheFailure('Failed to create action: $e'));
    }
  }

  @override
  Future<Result<TaskAction>> toggleDone(String id) async {
    try {
      final existing = await _isar.taskActionModels.filter().uuidEqualTo(id).findFirst();
      if (existing == null) {
        return Result.failure(NotFoundFailure('Action $id not found.'));
      }
      final newDone = !existing.done;
      existing.done = newDone;
      existing.completedAt = newDone ? DateTime.now() : null;
      await _isar.writeTxn(() => _isar.taskActionModels.put(existing));
      return Result.success(TaskActionMapper.toEntity(existing));
    } catch (e) {
      return Result.failure(CacheFailure('Failed to toggle action: $e'));
    }
  }
}
