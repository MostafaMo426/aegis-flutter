import 'package:isar/isar.dart';

import '../../domain/entities/focus_session.dart';

part 'focus_session_model.g.dart';

@collection
class FocusSessionModel {
  FocusSessionModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  String? missionUuid;

  @Index()
  late DateTime startTime;

  @Index()
  DateTime? endTime;

  @enumerated
  late FocusLockModeModel lockMode;

  bool completed = false;
}

enum FocusLockModeModel { off, soft, operatorMode, hard }

class FocusSessionMapper {
  FocusSessionMapper._();

  static FocusSession toEntity(FocusSessionModel model) {
    return FocusSession(
      id: model.uuid,
      missionId: model.missionUuid,
      startTime: model.startTime,
      endTime: model.endTime,
      lockMode: FocusLockMode.values[model.lockMode.index],
      completed: model.completed,
    );
  }

  static FocusSessionModel toModel(FocusSession entity, {int? existingIsarId}) {
    final model = FocusSessionModel()
      ..uuid = entity.id
      ..missionUuid = entity.missionId
      ..startTime = entity.startTime
      ..endTime = entity.endTime
      ..lockMode = FocusLockModeModel.values[entity.lockMode.index]
      ..completed = entity.completed;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}
