import 'package:isar/isar.dart';

import '../../domain/entities/aggregate_bucket.dart';

part 'aggregate_bucket_model.g.dart';

@collection
class AggregateBucketModel {
  AggregateBucketModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late DateTime periodStart;

  late DateTime periodEnd;
  int missionMinutes = 0;
  int driftMinutes = 0;
  int recoveryMinutes = 0;
  int neutralMinutes = 0;
  int eventCount = 0;
  bool finalized = false;
}

class AggregateBucketMapper {
  AggregateBucketMapper._();

  static AggregateBucket toEntity(AggregateBucketModel model) {
    return AggregateBucket(
      id: model.uuid,
      periodStart: model.periodStart,
      periodEnd: model.periodEnd,
      missionMinutes: model.missionMinutes,
      driftMinutes: model.driftMinutes,
      recoveryMinutes: model.recoveryMinutes,
      neutralMinutes: model.neutralMinutes,
      eventCount: model.eventCount,
      finalized: model.finalized,
    );
  }

  static AggregateBucketModel toModel(AggregateBucket entity, {int? existingIsarId}) {
    final model = AggregateBucketModel()
      ..uuid = entity.id
      ..periodStart = entity.periodStart
      ..periodEnd = entity.periodEnd
      ..missionMinutes = entity.missionMinutes
      ..driftMinutes = entity.driftMinutes
      ..recoveryMinutes = entity.recoveryMinutes
      ..neutralMinutes = entity.neutralMinutes
      ..eventCount = entity.eventCount
      ..finalized = entity.finalized;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}
