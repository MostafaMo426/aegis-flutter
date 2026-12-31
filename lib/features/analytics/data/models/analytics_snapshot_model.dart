import 'package:isar/isar.dart';

import '../../domain/entities/analytics_snapshot.dart';

part 'analytics_snapshot_model.g.dart';

@collection
class AnalyticsSnapshotModel {
  AnalyticsSnapshotModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late DateTime date;

  late double missionScore;
  late double driftScore;
  int totalTrackedMinutes = 0;

  @Index()
  late String sourceBucketUuid;

  late DateTime createdAt;
}

class AnalyticsSnapshotMapper {
  AnalyticsSnapshotMapper._();

  static AnalyticsSnapshot toEntity(AnalyticsSnapshotModel model) {
    return AnalyticsSnapshot(
      id: model.uuid,
      date: model.date,
      missionScore: model.missionScore,
      driftScore: model.driftScore,
      totalTrackedMinutes: model.totalTrackedMinutes,
      sourceBucketId: model.sourceBucketUuid,
      createdAt: model.createdAt,
    );
  }

  static AnalyticsSnapshotModel toModel(AnalyticsSnapshot entity, {int? existingIsarId}) {
    final model = AnalyticsSnapshotModel()
      ..uuid = entity.id
      ..date = entity.date
      ..missionScore = entity.missionScore
      ..driftScore = entity.driftScore
      ..totalTrackedMinutes = entity.totalTrackedMinutes
      ..sourceBucketUuid = entity.sourceBucketId
      ..createdAt = entity.createdAt;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}
