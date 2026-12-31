import 'package:isar/isar.dart';

import '../../domain/entities/awareness_entities.dart';

part 'operator_state_model.g.dart';

@collection
class OperatorStateModel {
  OperatorStateModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  @enumerated
  late OperatorStateTypeModel state;

  @Index()
  late DateTime startTime;
  DateTime? endTime;
  late double confidence;
  String reason = '';
}

enum OperatorStateTypeModel {
  focused,
  learning,
  building,
  recovery,
  drifting,
  avoiding,
  idle,
  sleeping,
}

class OperatorStateMapper {
  OperatorStateMapper._();

  static OperatorState toEntity(OperatorStateModel model) {
    return OperatorState(
      id: model.uuid,
      state: OperatorStateType.values[model.state.index],
      startTime: model.startTime,
      endTime: model.endTime,
      confidence: model.confidence,
      reason: model.reason,
    );
  }

  static OperatorStateModel toModel(OperatorState entity, {int? existingIsarId}) {
    final model = OperatorStateModel()
      ..uuid = entity.id
      ..state = OperatorStateTypeModel.values[entity.state.index]
      ..startTime = entity.startTime
      ..endTime = entity.endTime
      ..confidence = entity.confidence
      ..reason = entity.reason;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}
