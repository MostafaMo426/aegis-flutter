import 'package:isar/isar.dart';

import '../../domain/entities/pattern_observation.dart';

part 'pattern_observation_model.g.dart';

@collection
class PatternObservationModel {
  PatternObservationModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late DateTime computedAt;

  late String description;
  late double confidence;
}

class PatternObservationMapper {
  PatternObservationMapper._();

  static PatternObservation toEntity(PatternObservationModel model) {
    return PatternObservation(
      id: model.uuid,
      computedAt: model.computedAt,
      description: model.description,
      confidence: model.confidence,
    );
  }

  static PatternObservationModel toModel(PatternObservation entity) {
    return PatternObservationModel()
      ..uuid = entity.id
      ..computedAt = entity.computedAt
      ..description = entity.description
      ..confidence = entity.confidence;
  }
}
