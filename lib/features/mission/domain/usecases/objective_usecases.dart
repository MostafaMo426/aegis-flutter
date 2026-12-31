import 'package:uuid/uuid.dart';

import '../../../../core/error/result.dart';
import '../entities/objective.dart';
import '../repositories/mission_repository.dart';
import '../repositories/task_action_repository.dart';

const _uuid = Uuid();

class CreateObjective {
  const CreateObjective(this._repository);

  final MissionRepository _repository;

  Future<Result<Objective>> call({
    required String missionId,
    required String title,
    String description = '',
    DateTime? dueDate,
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      return Result.failure(const ValidationFailure('Objective title cannot be empty.'));
    }
    final now = DateTime.now();
    final objective = Objective(
      id: _uuid.v4(),
      missionId: missionId,
      title: trimmedTitle,
      description: description.trim(),
      dueDate: dueDate,
      createdAt: now,
      updatedAt: now,
    );
    return _repository.createObjective(objective);
  }
}

class CreateTaskAction {
  const CreateTaskAction(this._repository);

  final TaskActionRepository _repository;

  Future<Result<TaskAction>> call({
    required String objectiveId,
    required String title,
    DateTime? dueDate,
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      return Result.failure(const ValidationFailure('Action title cannot be empty.'));
    }
    final action = TaskAction(
      id: _uuid.v4(),
      objectiveId: objectiveId,
      title: trimmedTitle,
      done: false,
      dueDate: dueDate,
      createdAt: DateTime.now(),
    );
    return _repository.create(action);
  }
}

class ToggleTaskActionDone {
  const ToggleTaskActionDone(this._repository);

  final TaskActionRepository _repository;

  Future<Result<TaskAction>> call(String actionId) {
    return _repository.toggleDone(actionId);
  }
}

class GetActionsDueToday {
  const GetActionsDueToday(this._repository);

  final TaskActionRepository _repository;

  Future<Result<List<TaskAction>>> call() {
    return _repository.getDueToday();
  }
}
