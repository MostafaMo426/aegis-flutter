import 'package:isar/isar.dart';

import '../../domain/entities/awareness_entities.dart';

part 'drift_event_model.g.dart';

@collection
class DriftEventModel {
  DriftEventModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late DateTime timestamp;

  @enumerated
  late DriftSeverityModel severity;

  String trigger = '';
  bool resolved = false;
}

enum DriftSeverityModel { low, medium, high }

class DriftEventMapper {
  DriftEventMapper._();

  static DriftEvent toEntity(DriftEventModel model) {
    return DriftEvent(
      id: model.uuid,
      timestamp: model.timestamp,
      severity: DriftSeverity.values[model.severity.index],
      trigger: model.trigger,
      resolved: model.resolved,
    );
  }

  static DriftEventModel toModel(DriftEvent entity, {int? existingIsarId}) {
    final model = DriftEventModel()
      ..uuid = entity.id
      ..timestamp = entity.timestamp
      ..severity = DriftSeverityModel.values[entity.severity.index]
      ..trigger = entity.trigger
      ..resolved = entity.resolved;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}
