import 'package:isar/isar.dart';

import '../../domain/entities/identity_entities.dart';

part 'alter_ego_model.g.dart';

/// AlterEgo is a singleton document -- exactly one row is ever expected to
/// exist, always at isarId 1.
@collection
class AlterEgoModel {
  AlterEgoModel();

  Id isarId = 1;

  late String name;
  late String missionStatement;
  List<String> values = [];
  late DateTime updatedAt;

  // Map<String, double> is not a natively-supported Isar type -- an
  // embedded object list is the real, correct Isar representation.
  List<IdentityAttributeTargetModel> desiredAttributes = [];
}

@embedded
class IdentityAttributeTargetModel {
  String? key;
  double? value;
}

class AlterEgoMapper {
  AlterEgoMapper._();

  static AlterEgo toEntity(AlterEgoModel model) {
    final desiredAttributes = <String, double>{
      for (final target in model.desiredAttributes)
        if (target.key != null && target.value != null) target.key!: target.value!,
    };
    return AlterEgo(
      name: model.name,
      missionStatement: model.missionStatement,
      values: model.values,
      desiredAttributes: desiredAttributes,
      updatedAt: model.updatedAt,
    );
  }

  static AlterEgoModel toModel(AlterEgo entity) {
    return AlterEgoModel()
      ..isarId = 1
      ..name = entity.name
      ..missionStatement = entity.missionStatement
      ..values = entity.values
      ..updatedAt = entity.updatedAt
      ..desiredAttributes = [
        for (final entry in entity.desiredAttributes.entries)
          IdentityAttributeTargetModel()
            ..key = entry.key
            ..value = entry.value,
      ];
  }
}
