import 'package:isar/isar.dart';

import '../../domain/entities/identity_snapshot.dart';

part 'identity_snapshot_model.g.dart';

@collection
class IdentitySnapshotModel {
  IdentitySnapshotModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late DateTime timestamp;

  // Always required at creation -- never null -- so this uses @enumerated
  // directly with no sentinel value needed (that workaround is only
  // required for genuinely nullable enum fields, which this is not).
  @enumerated
  late IdentitySnapshotTriggerModel triggerSource;

  late double identityScore;

  double? discipline;
  double? focus;
  double? learning;
  double? execution;
  double? consistency;
  double? health;
  double? resilience;
  double? integrity;
  double? curiosity;
  double? technicalCompetence;
  double? leadership;
  double? emotionalStability;
  double? missionCommitment;
}

enum IdentitySnapshotTriggerModel { weekly, monthly, manualCheckpoint }

class IdentitySnapshotMapper {
  IdentitySnapshotMapper._();

  static IdentitySnapshot toEntity(IdentitySnapshotModel model) {
    return IdentitySnapshot(
      id: model.uuid,
      timestamp: model.timestamp,
      triggerSource: IdentitySnapshotTrigger.values[model.triggerSource.index],
      identityScore: model.identityScore,
      discipline: model.discipline,
      focus: model.focus,
      learning: model.learning,
      execution: model.execution,
      consistency: model.consistency,
      health: model.health,
      resilience: model.resilience,
      integrity: model.integrity,
      curiosity: model.curiosity,
      technicalCompetence: model.technicalCompetence,
      leadership: model.leadership,
      emotionalStability: model.emotionalStability,
      missionCommitment: model.missionCommitment,
    );
  }

  static IdentitySnapshotModel toModel(IdentitySnapshot entity, {int? existingIsarId}) {
    final model = IdentitySnapshotModel()
      ..uuid = entity.id
      ..timestamp = entity.timestamp
      ..triggerSource = IdentitySnapshotTriggerModel.values[entity.triggerSource.index]
      ..identityScore = entity.identityScore
      ..discipline = entity.discipline
      ..focus = entity.focus
      ..learning = entity.learning
      ..execution = entity.execution
      ..consistency = entity.consistency
      ..health = entity.health
      ..resilience = entity.resilience
      ..integrity = entity.integrity
      ..curiosity = entity.curiosity
      ..technicalCompetence = entity.technicalCompetence
      ..leadership = entity.leadership
      ..emotionalStability = entity.emotionalStability
      ..missionCommitment = entity.missionCommitment;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}
