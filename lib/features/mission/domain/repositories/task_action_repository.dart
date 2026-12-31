import '../../../../core/error/result.dart';
import '../entities/objective.dart';

abstract interface class TaskActionRepository {
  Future<Result<List<TaskAction>>> getForObjective(String objectiveId);

  Future<Result<List<TaskAction>>> getDueToday();

  Future<Result<TaskAction>> create(TaskAction action);

  Future<Result<TaskAction>> toggleDone(String id);
}
