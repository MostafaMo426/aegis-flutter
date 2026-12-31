import 'package:isar/isar.dart';

import '../../domain/entities/identity_entities.dart';

part 'non_negotiable_model.g.dart';

@collection
class NonNegotiableModel {
  NonNegotiableModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  late String title;
  String description = '';

  @Index()
  late String category;

  @Index()
  bool active = true;

  late DateTime createdAt;
}

@collection
class NonNegotiableViolationModel {
  NonNegotiableViolationModel();

  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String uuid;

  @Index()
  late String nonNegotiableUuid;

  @Index()
  late DateTime timestamp;

  String note = '';
}

class NonNegotiableMapper {
  NonNegotiableMapper._();

  static NonNegotiable toEntity(NonNegotiableModel model) {
    return NonNegotiable(
      id: model.uuid,
      title: model.title,
      description: model.description,
      category: model.category,
      active: model.active,
      createdAt: model.createdAt,
    );
  }

  static NonNegotiableModel toModel(NonNegotiable entity, {int? existingIsarId}) {
    final model = NonNegotiableModel()
      ..uuid = entity.id
      ..title = entity.title
      ..description = entity.description
      ..category = entity.category
      ..active = entity.active
      ..createdAt = entity.createdAt;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}

class NonNegotiableViolationMapper {
  NonNegotiableViolationMapper._();

  static NonNegotiableViolation toEntity(NonNegotiableViolationModel model) {
    return NonNegotiableViolation(
      id: model.uuid,
      nonNegotiableId: model.nonNegotiableUuid,
      timestamp: model.timestamp,
      note: model.note,
    );
  }

  static NonNegotiableViolationModel toModel(
    NonNegotiableViolation entity, {
    int? existingIsarId,
  }) {
    final model = NonNegotiableViolationModel()
      ..uuid = entity.id
      ..nonNegotiableUuid = entity.nonNegotiableId
      ..timestamp = entity.timestamp
      ..note = entity.note;
    if (existingIsarId != null) model.isarId = existingIsarId;
    return model;
  }
}
