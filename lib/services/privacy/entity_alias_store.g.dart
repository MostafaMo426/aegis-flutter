// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entity_alias_store.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetEntityAliasModelCollection on Isar {
  IsarCollection<EntityAliasModel> get entityAliasModels => this.collection();
}

const EntityAliasModelSchema = CollectionSchema(
  name: r'EntityAliasModel',
  id: -7071419696613379908,
  properties: {
    r'abstractRole': PropertySchema(
      id: 0,
      name: r'abstractRole',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'entityType': PropertySchema(
      id: 2,
      name: r'entityType',
      type: IsarType.byte,
      enumMap: _EntityAliasModelentityTypeEnumValueMap,
    ),
    r'realValue': PropertySchema(
      id: 3,
      name: r'realValue',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 4,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _entityAliasModelEstimateSize,
  serialize: _entityAliasModelSerialize,
  deserialize: _entityAliasModelDeserialize,
  deserializeProp: _entityAliasModelDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'uuid': IndexSchema(
      id: 2134397340427724972,
      name: r'uuid',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'uuid',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'realValue': IndexSchema(
      id: 4780355952195603990,
      name: r'realValue',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'realValue',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'abstractRole': IndexSchema(
      id: 2539514143375719785,
      name: r'abstractRole',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'abstractRole',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _entityAliasModelGetId,
  getLinks: _entityAliasModelGetLinks,
  attach: _entityAliasModelAttach,
  version: '3.1.0+1',
);

int _entityAliasModelEstimateSize(
  EntityAliasModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.abstractRole.length * 3;
  bytesCount += 3 + object.realValue.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _entityAliasModelSerialize(
  EntityAliasModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.abstractRole);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeByte(offsets[2], object.entityType.index);
  writer.writeString(offsets[3], object.realValue);
  writer.writeString(offsets[4], object.uuid);
}

EntityAliasModel _entityAliasModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = EntityAliasModel();
  object.abstractRole = reader.readString(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.entityType = _EntityAliasModelentityTypeValueEnumMap[
          reader.readByteOrNull(offsets[2])] ??
      EntityTypeModel.person;
  object.isarId = id;
  object.realValue = reader.readString(offsets[3]);
  object.uuid = reader.readString(offsets[4]);
  return object;
}

P _entityAliasModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (_EntityAliasModelentityTypeValueEnumMap[
              reader.readByteOrNull(offset)] ??
          EntityTypeModel.person) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _EntityAliasModelentityTypeEnumValueMap = {
  'person': 0,
  'organization': 1,
  'place': 2,
  'other': 3,
};
const _EntityAliasModelentityTypeValueEnumMap = {
  0: EntityTypeModel.person,
  1: EntityTypeModel.organization,
  2: EntityTypeModel.place,
  3: EntityTypeModel.other,
};

Id _entityAliasModelGetId(EntityAliasModel object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _entityAliasModelGetLinks(EntityAliasModel object) {
  return [];
}

void _entityAliasModelAttach(
    IsarCollection<dynamic> col, Id id, EntityAliasModel object) {
  object.isarId = id;
}

extension EntityAliasModelByIndex on IsarCollection<EntityAliasModel> {
  Future<EntityAliasModel?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  EntityAliasModel? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<EntityAliasModel?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<EntityAliasModel?> getAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'uuid', values);
  }

  Future<int> deleteAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'uuid', values);
  }

  int deleteAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'uuid', values);
  }

  Future<Id> putByUuid(EntityAliasModel object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(EntityAliasModel object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<EntityAliasModel> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<EntityAliasModel> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension EntityAliasModelQueryWhereSort
    on QueryBuilder<EntityAliasModel, EntityAliasModel, QWhere> {
  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension EntityAliasModelQueryWhere
    on QueryBuilder<EntityAliasModel, EntityAliasModel, QWhereClause> {
  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      isarIdNotEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      isarIdBetween(
    Id lowerIsarId,
    Id upperIsarId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerIsarId,
        includeLower: includeLower,
        upper: upperIsarId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      uuidNotEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [],
              upper: [uuid],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [uuid],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [uuid],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [],
              upper: [uuid],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      realValueEqualTo(String realValue) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'realValue',
        value: [realValue],
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      realValueNotEqualTo(String realValue) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'realValue',
              lower: [],
              upper: [realValue],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'realValue',
              lower: [realValue],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'realValue',
              lower: [realValue],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'realValue',
              lower: [],
              upper: [realValue],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      abstractRoleEqualTo(String abstractRole) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'abstractRole',
        value: [abstractRole],
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterWhereClause>
      abstractRoleNotEqualTo(String abstractRole) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'abstractRole',
              lower: [],
              upper: [abstractRole],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'abstractRole',
              lower: [abstractRole],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'abstractRole',
              lower: [abstractRole],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'abstractRole',
              lower: [],
              upper: [abstractRole],
              includeUpper: false,
            ));
      }
    });
  }
}

extension EntityAliasModelQueryFilter
    on QueryBuilder<EntityAliasModel, EntityAliasModel, QFilterCondition> {
  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      abstractRoleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'abstractRole',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      abstractRoleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'abstractRole',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      abstractRoleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'abstractRole',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      abstractRoleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'abstractRole',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      abstractRoleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'abstractRole',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      abstractRoleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'abstractRole',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      abstractRoleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'abstractRole',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      abstractRoleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'abstractRole',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      abstractRoleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'abstractRole',
        value: '',
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      abstractRoleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'abstractRole',
        value: '',
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      entityTypeEqualTo(EntityTypeModel value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'entityType',
        value: value,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      entityTypeGreaterThan(
    EntityTypeModel value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'entityType',
        value: value,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      entityTypeLessThan(
    EntityTypeModel value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'entityType',
        value: value,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      entityTypeBetween(
    EntityTypeModel lower,
    EntityTypeModel upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'entityType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      isarIdGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      isarIdLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      isarIdBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'isarId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      realValueEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'realValue',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      realValueGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'realValue',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      realValueLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'realValue',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      realValueBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'realValue',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      realValueStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'realValue',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      realValueEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'realValue',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      realValueContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'realValue',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      realValueMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'realValue',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      realValueIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'realValue',
        value: '',
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      realValueIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'realValue',
        value: '',
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension EntityAliasModelQueryObject
    on QueryBuilder<EntityAliasModel, EntityAliasModel, QFilterCondition> {}

extension EntityAliasModelQueryLinks
    on QueryBuilder<EntityAliasModel, EntityAliasModel, QFilterCondition> {}

extension EntityAliasModelQuerySortBy
    on QueryBuilder<EntityAliasModel, EntityAliasModel, QSortBy> {
  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      sortByAbstractRole() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'abstractRole', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      sortByAbstractRoleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'abstractRole', Sort.desc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      sortByEntityType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'entityType', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      sortByEntityTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'entityType', Sort.desc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      sortByRealValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'realValue', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      sortByRealValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'realValue', Sort.desc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy> sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension EntityAliasModelQuerySortThenBy
    on QueryBuilder<EntityAliasModel, EntityAliasModel, QSortThenBy> {
  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByAbstractRole() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'abstractRole', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByAbstractRoleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'abstractRole', Sort.desc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByEntityType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'entityType', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByEntityTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'entityType', Sort.desc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByRealValue() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'realValue', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByRealValueDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'realValue', Sort.desc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy> thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QAfterSortBy>
      thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension EntityAliasModelQueryWhereDistinct
    on QueryBuilder<EntityAliasModel, EntityAliasModel, QDistinct> {
  QueryBuilder<EntityAliasModel, EntityAliasModel, QDistinct>
      distinctByAbstractRole({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'abstractRole', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QDistinct>
      distinctByEntityType() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'entityType');
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QDistinct>
      distinctByRealValue({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'realValue', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<EntityAliasModel, EntityAliasModel, QDistinct> distinctByUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension EntityAliasModelQueryProperty
    on QueryBuilder<EntityAliasModel, EntityAliasModel, QQueryProperty> {
  QueryBuilder<EntityAliasModel, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<EntityAliasModel, String, QQueryOperations>
      abstractRoleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'abstractRole');
    });
  }

  QueryBuilder<EntityAliasModel, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<EntityAliasModel, EntityTypeModel, QQueryOperations>
      entityTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'entityType');
    });
  }

  QueryBuilder<EntityAliasModel, String, QQueryOperations> realValueProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'realValue');
    });
  }

  QueryBuilder<EntityAliasModel, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}
