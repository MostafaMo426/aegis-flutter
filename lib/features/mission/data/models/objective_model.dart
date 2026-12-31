import 'package:isar/isar.dart';

import '../../domain/entities/objective.dart';

part 'objective_model.g.dart';

@collection
class ObjectiveModel {
  ObjectiveModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late String missionUuid;

  late String title;
  String description = '';
  int completionPercent = 0;
  DateTime? dueDate;
  late DateTime createdAt;
  late DateTime updatedAt;
}

@collection
class TaskActionModel {
  TaskActionModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late String objectiveUuid;

  late String title;

  @Index()
  bool done = false;

  DateTime? dueDate;
  late DateTime createdAt;
  DateTime? completedAt;
}

class ObjectiveMapper {
  ObjectiveMapper._();

  static Objective toEntity(ObjectiveModel model) {
    return Objective(
      id: model.uuid,
      missionId: model.missionUuid,
      title: model.title,
      description: model.description,
      completionPercent: model.completionPercent,
      dueDate: model.dueDate,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  static ObjectiveModel toModel(Objective entity, {int? existingIsarId}) {
    final model = ObjectiveModel()
      ..uuid = entity.id
      ..missionUuid = entity.missionId
      ..title = entity.title
      ..description = entity.description
      ..completionPercent = entity.completionPercent
      ..dueDate = entity.dueDate
      ..createdAt = entity.createdAt
      ..updatedAt = entity.updatedAt;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}

class TaskActionMapper {
  TaskActionMapper._();

  static TaskAction toEntity(TaskActionModel model) {
    return TaskAction(
      id: model.uuid,
      objectiveId: model.objectiveUuid,
      title: model.title,
      done: model.done,
      dueDate: model.dueDate,
      createdAt: model.createdAt,
      completedAt: model.completedAt,
    );
  }

  static TaskActionModel toModel(TaskAction entity, {int? existingIsarId}) {
    final model = TaskActionModel()
      ..uuid = entity.id
      ..objectiveUuid = entity.objectiveId
      ..title = entity.title
      ..done = entity.done
      ..dueDate = entity.dueDate
      ..createdAt = entity.createdAt
      ..completedAt = entity.completedAt;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}
