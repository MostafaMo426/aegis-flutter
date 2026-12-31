// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'identity_snapshot_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetIdentitySnapshotModelCollection on Isar {
  IsarCollection<IdentitySnapshotModel> get identitySnapshotModels =>
      this.collection();
}

const IdentitySnapshotModelSchema = CollectionSchema(
  name: r'IdentitySnapshotModel',
  id: 1850028007522868176,
  properties: {
    r'consistency': PropertySchema(
      id: 0,
      name: r'consistency',
      type: IsarType.double,
    ),
    r'curiosity': PropertySchema(
      id: 1,
      name: r'curiosity',
      type: IsarType.double,
    ),
    r'discipline': PropertySchema(
      id: 2,
      name: r'discipline',
      type: IsarType.double,
    ),
    r'emotionalStability': PropertySchema(
      id: 3,
      name: r'emotionalStability',
      type: IsarType.double,
    ),
    r'execution': PropertySchema(
      id: 4,
      name: r'execution',
      type: IsarType.double,
    ),
    r'focus': PropertySchema(
      id: 5,
      name: r'focus',
      type: IsarType.double,
    ),
    r'health': PropertySchema(
      id: 6,
      name: r'health',
      type: IsarType.double,
    ),
    r'identityScore': PropertySchema(
      id: 7,
      name: r'identityScore',
      type: IsarType.double,
    ),
    r'integrity': PropertySchema(
      id: 8,
      name: r'integrity',
      type: IsarType.double,
    ),
    r'leadership': PropertySchema(
      id: 9,
      name: r'leadership',
      type: IsarType.double,
    ),
    r'learning': PropertySchema(
      id: 10,
      name: r'learning',
      type: IsarType.double,
    ),
    r'missionCommitment': PropertySchema(
      id: 11,
      name: r'missionCommitment',
      type: IsarType.double,
    ),
    r'resilience': PropertySchema(
      id: 12,
      name: r'resilience',
      type: IsarType.double,
    ),
    r'technicalCompetence': PropertySchema(
      id: 13,
      name: r'technicalCompetence',
      type: IsarType.double,
    ),
    r'timestamp': PropertySchema(
      id: 14,
      name: r'timestamp',
      type: IsarType.dateTime,
    ),
    r'triggerSource': PropertySchema(
      id: 15,
      name: r'triggerSource',
      type: IsarType.byte,
      enumMap: _IdentitySnapshotModeltriggerSourceEnumValueMap,
    ),
    r'uuid': PropertySchema(
      id: 16,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _identitySnapshotModelEstimateSize,
  serialize: _identitySnapshotModelSerialize,
  deserialize: _identitySnapshotModelDeserialize,
  deserializeProp: _identitySnapshotModelDeserializeProp,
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
    r'timestamp': IndexSchema(
      id: 1852253767416892198,
      name: r'timestamp',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'timestamp',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _identitySnapshotModelGetId,
  getLinks: _identitySnapshotModelGetLinks,
  attach: _identitySnapshotModelAttach,
  version: '3.1.0+1',
);

int _identitySnapshotModelEstimateSize(
  IdentitySnapshotModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _identitySnapshotModelSerialize(
  IdentitySnapshotModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.consistency);
  writer.writeDouble(offsets[1], object.curiosity);
  writer.writeDouble(offsets[2], object.discipline);
  writer.writeDouble(offsets[3], object.emotionalStability);
  writer.writeDouble(offsets[4], object.execution);
  writer.writeDouble(offsets[5], object.focus);
  writer.writeDouble(offsets[6], object.health);
  writer.writeDouble(offsets[7], object.identityScore);
  writer.writeDouble(offsets[8], object.integrity);
  writer.writeDouble(offsets[9], object.leadership);
  writer.writeDouble(offsets[10], object.learning);
  writer.writeDouble(offsets[11], object.missionCommitment);
  writer.writeDouble(offsets[12], object.resilience);
  writer.writeDouble(offsets[13], object.technicalCompetence);
  writer.writeDateTime(offsets[14], object.timestamp);
  writer.writeByte(offsets[15], object.triggerSource.index);
  writer.writeString(offsets[16], object.uuid);
}

IdentitySnapshotModel _identitySnapshotModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = IdentitySnapshotModel();
  object.consistency = reader.readDoubleOrNull(offsets[0]);
  object.curiosity = reader.readDoubleOrNull(offsets[1]);
  object.discipline = reader.readDoubleOrNull(offsets[2]);
  object.emotionalStability = reader.readDoubleOrNull(offsets[3]);
  object.execution = reader.readDoubleOrNull(offsets[4]);
  object.focus = reader.readDoubleOrNull(offsets[5]);
  object.health = reader.readDoubleOrNull(offsets[6]);
  object.identityScore = reader.readDouble(offsets[7]);
  object.integrity = reader.readDoubleOrNull(offsets[8]);
  object.isarId = id;
  object.leadership = reader.readDoubleOrNull(offsets[9]);
  object.learning = reader.readDoubleOrNull(offsets[10]);
  object.missionCommitment = reader.readDoubleOrNull(offsets[11]);
  object.resilience = reader.readDoubleOrNull(offsets[12]);
  object.technicalCompetence = reader.readDoubleOrNull(offsets[13]);
  object.timestamp = reader.readDateTime(offsets[14]);
  object.triggerSource = _IdentitySnapshotModeltriggerSourceValueEnumMap[
          reader.readByteOrNull(offsets[15])] ??
      IdentitySnapshotTriggerModel.weekly;
  object.uuid = reader.readString(offsets[16]);
  return object;
}

P _identitySnapshotModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDoubleOrNull(offset)) as P;
    case 1:
      return (reader.readDoubleOrNull(offset)) as P;
    case 2:
      return (reader.readDoubleOrNull(offset)) as P;
    case 3:
      return (reader.readDoubleOrNull(offset)) as P;
    case 4:
      return (reader.readDoubleOrNull(offset)) as P;
    case 5:
      return (reader.readDoubleOrNull(offset)) as P;
    case 6:
      return (reader.readDoubleOrNull(offset)) as P;
    case 7:
      return (reader.readDouble(offset)) as P;
    case 8:
      return (reader.readDoubleOrNull(offset)) as P;
    case 9:
      return (reader.readDoubleOrNull(offset)) as P;
    case 10:
      return (reader.readDoubleOrNull(offset)) as P;
    case 11:
      return (reader.readDoubleOrNull(offset)) as P;
    case 12:
      return (reader.readDoubleOrNull(offset)) as P;
    case 13:
      return (reader.readDoubleOrNull(offset)) as P;
    case 14:
      return (reader.readDateTime(offset)) as P;
    case 15:
      return (_IdentitySnapshotModeltriggerSourceValueEnumMap[
              reader.readByteOrNull(offset)] ??
          IdentitySnapshotTriggerModel.weekly) as P;
    case 16:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _IdentitySnapshotModeltriggerSourceEnumValueMap = {
  'weekly': 0,
  'monthly': 1,
  'manualCheckpoint': 2,
};
const _IdentitySnapshotModeltriggerSourceValueEnumMap = {
  0: IdentitySnapshotTriggerModel.weekly,
  1: IdentitySnapshotTriggerModel.monthly,
  2: IdentitySnapshotTriggerModel.manualCheckpoint,
};

Id _identitySnapshotModelGetId(IdentitySnapshotModel object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _identitySnapshotModelGetLinks(
    IdentitySnapshotModel object) {
  return [];
}

void _identitySnapshotModelAttach(
    IsarCollection<dynamic> col, Id id, IdentitySnapshotModel object) {
  object.isarId = id;
}

extension IdentitySnapshotModelByIndex
    on IsarCollection<IdentitySnapshotModel> {
  Future<IdentitySnapshotModel?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  IdentitySnapshotModel? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<IdentitySnapshotModel?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<IdentitySnapshotModel?> getAllByUuidSync(List<String> uuidValues) {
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

  Future<Id> putByUuid(IdentitySnapshotModel object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(IdentitySnapshotModel object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<IdentitySnapshotModel> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<IdentitySnapshotModel> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension IdentitySnapshotModelQueryWhereSort
    on QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QWhere> {
  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhere>
      anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhere>
      anyTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'timestamp'),
      );
    });
  }
}

extension IdentitySnapshotModelQueryWhere on QueryBuilder<IdentitySnapshotModel,
    IdentitySnapshotModel, QWhereClause> {
  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
      isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
      isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
      isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
      uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
      timestampEqualTo(DateTime timestamp) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'timestamp',
        value: [timestamp],
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
      timestampNotEqualTo(DateTime timestamp) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'timestamp',
              lower: [],
              upper: [timestamp],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'timestamp',
              lower: [timestamp],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'timestamp',
              lower: [timestamp],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'timestamp',
              lower: [],
              upper: [timestamp],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
      timestampGreaterThan(
    DateTime timestamp, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'timestamp',
        lower: [timestamp],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
      timestampLessThan(
    DateTime timestamp, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'timestamp',
        lower: [],
        upper: [timestamp],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterWhereClause>
      timestampBetween(
    DateTime lowerTimestamp,
    DateTime upperTimestamp, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'timestamp',
        lower: [lowerTimestamp],
        includeLower: includeLower,
        upper: [upperTimestamp],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension IdentitySnapshotModelQueryFilter on QueryBuilder<
    IdentitySnapshotModel, IdentitySnapshotModel, QFilterCondition> {
  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> consistencyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'consistency',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> consistencyIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'consistency',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> consistencyEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'consistency',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> consistencyGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'consistency',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> consistencyLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'consistency',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> consistencyBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'consistency',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> curiosityIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'curiosity',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> curiosityIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'curiosity',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> curiosityEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'curiosity',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> curiosityGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'curiosity',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> curiosityLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'curiosity',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> curiosityBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'curiosity',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> disciplineIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'discipline',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> disciplineIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'discipline',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> disciplineEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'discipline',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> disciplineGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'discipline',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> disciplineLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'discipline',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> disciplineBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'discipline',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> emotionalStabilityIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'emotionalStability',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> emotionalStabilityIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'emotionalStability',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> emotionalStabilityEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'emotionalStability',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> emotionalStabilityGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'emotionalStability',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> emotionalStabilityLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'emotionalStability',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> emotionalStabilityBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'emotionalStability',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> executionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'execution',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> executionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'execution',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> executionEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'execution',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> executionGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'execution',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> executionLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'execution',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> executionBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'execution',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> focusIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'focus',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> focusIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'focus',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> focusEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'focus',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> focusGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'focus',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> focusLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'focus',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> focusBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'focus',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> healthIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'health',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> healthIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'health',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> healthEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'health',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> healthGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'health',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> healthLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'health',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> healthBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'health',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> identityScoreEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'identityScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> identityScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'identityScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> identityScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'identityScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> identityScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'identityScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> integrityIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'integrity',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> integrityIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'integrity',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> integrityEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'integrity',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> integrityGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'integrity',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> integrityLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'integrity',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> integrityBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'integrity',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> isarIdGreaterThan(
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> isarIdLessThan(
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> isarIdBetween(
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> leadershipIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'leadership',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> leadershipIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'leadership',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> leadershipEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'leadership',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> leadershipGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'leadership',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> leadershipLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'leadership',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> leadershipBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'leadership',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> learningIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'learning',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> learningIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'learning',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> learningEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'learning',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> learningGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'learning',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> learningLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'learning',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> learningBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'learning',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> missionCommitmentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'missionCommitment',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> missionCommitmentIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'missionCommitment',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> missionCommitmentEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'missionCommitment',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> missionCommitmentGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'missionCommitment',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> missionCommitmentLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'missionCommitment',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> missionCommitmentBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'missionCommitment',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> resilienceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'resilience',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> resilienceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'resilience',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> resilienceEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'resilience',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> resilienceGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'resilience',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> resilienceLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'resilience',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> resilienceBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'resilience',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> technicalCompetenceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'technicalCompetence',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> technicalCompetenceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'technicalCompetence',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> technicalCompetenceEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'technicalCompetence',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> technicalCompetenceGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'technicalCompetence',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> technicalCompetenceLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'technicalCompetence',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> technicalCompetenceBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'technicalCompetence',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> timestampEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> timestampGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> timestampLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> timestampBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timestamp',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
          QAfterFilterCondition>
      triggerSourceEqualTo(IdentitySnapshotTriggerModel value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'triggerSource',
        value: value,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> triggerSourceGreaterThan(
    IdentitySnapshotTriggerModel value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'triggerSource',
        value: value,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> triggerSourceLessThan(
    IdentitySnapshotTriggerModel value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'triggerSource',
        value: value,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> triggerSourceBetween(
    IdentitySnapshotTriggerModel lower,
    IdentitySnapshotTriggerModel upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'triggerSource',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> uuidEqualTo(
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> uuidGreaterThan(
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> uuidLessThan(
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> uuidBetween(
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> uuidStartsWith(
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> uuidEndsWith(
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

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
          QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
          QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel,
      QAfterFilterCondition> uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension IdentitySnapshotModelQueryObject on QueryBuilder<
    IdentitySnapshotModel, IdentitySnapshotModel, QFilterCondition> {}

extension IdentitySnapshotModelQueryLinks on QueryBuilder<IdentitySnapshotModel,
    IdentitySnapshotModel, QFilterCondition> {}

extension IdentitySnapshotModelQuerySortBy
    on QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QSortBy> {
  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByConsistency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consistency', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByConsistencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consistency', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByCuriosity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'curiosity', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByCuriosityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'curiosity', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByDiscipline() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discipline', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByDisciplineDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discipline', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByEmotionalStability() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emotionalStability', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByEmotionalStabilityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emotionalStability', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByExecution() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'execution', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByExecutionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'execution', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByFocus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'focus', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByFocusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'focus', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByHealth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'health', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByHealthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'health', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByIdentityScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'identityScore', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByIdentityScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'identityScore', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByIntegrity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'integrity', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByIntegrityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'integrity', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByLeadership() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leadership', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByLeadershipDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leadership', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByLearning() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'learning', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByLearningDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'learning', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByMissionCommitment() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionCommitment', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByMissionCommitmentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionCommitment', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByResilience() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resilience', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByResilienceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resilience', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByTechnicalCompetence() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'technicalCompetence', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByTechnicalCompetenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'technicalCompetence', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByTriggerSource() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerSource', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByTriggerSourceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerSource', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension IdentitySnapshotModelQuerySortThenBy
    on QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QSortThenBy> {
  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByConsistency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consistency', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByConsistencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'consistency', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByCuriosity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'curiosity', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByCuriosityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'curiosity', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByDiscipline() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discipline', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByDisciplineDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'discipline', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByEmotionalStability() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emotionalStability', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByEmotionalStabilityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'emotionalStability', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByExecution() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'execution', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByExecutionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'execution', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByFocus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'focus', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByFocusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'focus', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByHealth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'health', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByHealthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'health', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByIdentityScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'identityScore', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByIdentityScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'identityScore', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByIntegrity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'integrity', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByIntegrityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'integrity', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByLeadership() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leadership', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByLeadershipDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leadership', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByLearning() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'learning', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByLearningDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'learning', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByMissionCommitment() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionCommitment', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByMissionCommitmentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionCommitment', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByResilience() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resilience', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByResilienceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resilience', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByTechnicalCompetence() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'technicalCompetence', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByTechnicalCompetenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'technicalCompetence', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByTriggerSource() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerSource', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByTriggerSourceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'triggerSource', Sort.desc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QAfterSortBy>
      thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension IdentitySnapshotModelQueryWhereDistinct
    on QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct> {
  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByConsistency() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'consistency');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByCuriosity() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'curiosity');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByDiscipline() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'discipline');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByEmotionalStability() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'emotionalStability');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByExecution() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'execution');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByFocus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'focus');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByHealth() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'health');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByIdentityScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'identityScore');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByIntegrity() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'integrity');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByLeadership() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'leadership');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByLearning() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'learning');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByMissionCommitment() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'missionCommitment');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByResilience() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'resilience');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByTechnicalCompetence() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'technicalCompetence');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timestamp');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByTriggerSource() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'triggerSource');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotModel, QDistinct>
      distinctByUuid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension IdentitySnapshotModelQueryProperty on QueryBuilder<
    IdentitySnapshotModel, IdentitySnapshotModel, QQueryProperty> {
  QueryBuilder<IdentitySnapshotModel, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      consistencyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'consistency');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      curiosityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'curiosity');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      disciplineProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'discipline');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      emotionalStabilityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'emotionalStability');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      executionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'execution');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      focusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'focus');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      healthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'health');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double, QQueryOperations>
      identityScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'identityScore');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      integrityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'integrity');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      leadershipProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'leadership');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      learningProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'learning');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      missionCommitmentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'missionCommitment');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      resilienceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'resilience');
    });
  }

  QueryBuilder<IdentitySnapshotModel, double?, QQueryOperations>
      technicalCompetenceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'technicalCompetence');
    });
  }

  QueryBuilder<IdentitySnapshotModel, DateTime, QQueryOperations>
      timestampProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timestamp');
    });
  }

  QueryBuilder<IdentitySnapshotModel, IdentitySnapshotTriggerModel,
      QQueryOperations> triggerSourceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'triggerSource');
    });
  }

  QueryBuilder<IdentitySnapshotModel, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}
