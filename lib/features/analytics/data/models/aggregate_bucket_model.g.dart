// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aggregate_bucket_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAggregateBucketModelCollection on Isar {
  IsarCollection<AggregateBucketModel> get aggregateBucketModels =>
      this.collection();
}

const AggregateBucketModelSchema = CollectionSchema(
  name: r'AggregateBucketModel',
  id: 6128587237197541698,
  properties: {
    r'driftMinutes': PropertySchema(
      id: 0,
      name: r'driftMinutes',
      type: IsarType.long,
    ),
    r'eventCount': PropertySchema(
      id: 1,
      name: r'eventCount',
      type: IsarType.long,
    ),
    r'finalized': PropertySchema(
      id: 2,
      name: r'finalized',
      type: IsarType.bool,
    ),
    r'missionMinutes': PropertySchema(
      id: 3,
      name: r'missionMinutes',
      type: IsarType.long,
    ),
    r'neutralMinutes': PropertySchema(
      id: 4,
      name: r'neutralMinutes',
      type: IsarType.long,
    ),
    r'periodEnd': PropertySchema(
      id: 5,
      name: r'periodEnd',
      type: IsarType.dateTime,
    ),
    r'periodStart': PropertySchema(
      id: 6,
      name: r'periodStart',
      type: IsarType.dateTime,
    ),
    r'recoveryMinutes': PropertySchema(
      id: 7,
      name: r'recoveryMinutes',
      type: IsarType.long,
    ),
    r'uuid': PropertySchema(
      id: 8,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _aggregateBucketModelEstimateSize,
  serialize: _aggregateBucketModelSerialize,
  deserialize: _aggregateBucketModelDeserialize,
  deserializeProp: _aggregateBucketModelDeserializeProp,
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
    r'periodStart': IndexSchema(
      id: -7133903706047263368,
      name: r'periodStart',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'periodStart',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _aggregateBucketModelGetId,
  getLinks: _aggregateBucketModelGetLinks,
  attach: _aggregateBucketModelAttach,
  version: '3.1.0+1',
);

int _aggregateBucketModelEstimateSize(
  AggregateBucketModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _aggregateBucketModelSerialize(
  AggregateBucketModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.driftMinutes);
  writer.writeLong(offsets[1], object.eventCount);
  writer.writeBool(offsets[2], object.finalized);
  writer.writeLong(offsets[3], object.missionMinutes);
  writer.writeLong(offsets[4], object.neutralMinutes);
  writer.writeDateTime(offsets[5], object.periodEnd);
  writer.writeDateTime(offsets[6], object.periodStart);
  writer.writeLong(offsets[7], object.recoveryMinutes);
  writer.writeString(offsets[8], object.uuid);
}

AggregateBucketModel _aggregateBucketModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AggregateBucketModel();
  object.driftMinutes = reader.readLong(offsets[0]);
  object.eventCount = reader.readLong(offsets[1]);
  object.finalized = reader.readBool(offsets[2]);
  object.isarId = id;
  object.missionMinutes = reader.readLong(offsets[3]);
  object.neutralMinutes = reader.readLong(offsets[4]);
  object.periodEnd = reader.readDateTime(offsets[5]);
  object.periodStart = reader.readDateTime(offsets[6]);
  object.recoveryMinutes = reader.readLong(offsets[7]);
  object.uuid = reader.readString(offsets[8]);
  return object;
}

P _aggregateBucketModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    case 6:
      return (reader.readDateTime(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _aggregateBucketModelGetId(AggregateBucketModel object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _aggregateBucketModelGetLinks(
    AggregateBucketModel object) {
  return [];
}

void _aggregateBucketModelAttach(
    IsarCollection<dynamic> col, Id id, AggregateBucketModel object) {
  object.isarId = id;
}

extension AggregateBucketModelByIndex on IsarCollection<AggregateBucketModel> {
  Future<AggregateBucketModel?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  AggregateBucketModel? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<AggregateBucketModel?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<AggregateBucketModel?> getAllByUuidSync(List<String> uuidValues) {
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

  Future<Id> putByUuid(AggregateBucketModel object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(AggregateBucketModel object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<AggregateBucketModel> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<AggregateBucketModel> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension AggregateBucketModelQueryWhereSort
    on QueryBuilder<AggregateBucketModel, AggregateBucketModel, QWhere> {
  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhere>
      anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhere>
      anyPeriodStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'periodStart'),
      );
    });
  }
}

extension AggregateBucketModelQueryWhere
    on QueryBuilder<AggregateBucketModel, AggregateBucketModel, QWhereClause> {
  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
      isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
      isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
      isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
      uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
      periodStartEqualTo(DateTime periodStart) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'periodStart',
        value: [periodStart],
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
      periodStartNotEqualTo(DateTime periodStart) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'periodStart',
              lower: [],
              upper: [periodStart],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'periodStart',
              lower: [periodStart],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'periodStart',
              lower: [periodStart],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'periodStart',
              lower: [],
              upper: [periodStart],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
      periodStartGreaterThan(
    DateTime periodStart, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'periodStart',
        lower: [periodStart],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
      periodStartLessThan(
    DateTime periodStart, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'periodStart',
        lower: [],
        upper: [periodStart],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterWhereClause>
      periodStartBetween(
    DateTime lowerPeriodStart,
    DateTime upperPeriodStart, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'periodStart',
        lower: [lowerPeriodStart],
        includeLower: includeLower,
        upper: [upperPeriodStart],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension AggregateBucketModelQueryFilter on QueryBuilder<AggregateBucketModel,
    AggregateBucketModel, QFilterCondition> {
  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> driftMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'driftMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> driftMinutesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'driftMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> driftMinutesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'driftMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> driftMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'driftMinutes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> eventCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'eventCount',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> eventCountGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'eventCount',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> eventCountLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'eventCount',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> eventCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'eventCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> finalizedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'finalized',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> missionMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'missionMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> missionMinutesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'missionMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> missionMinutesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'missionMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> missionMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'missionMinutes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> neutralMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'neutralMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> neutralMinutesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'neutralMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> neutralMinutesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'neutralMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> neutralMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'neutralMinutes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> periodEndEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'periodEnd',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> periodEndGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'periodEnd',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> periodEndLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'periodEnd',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> periodEndBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'periodEnd',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> periodStartEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'periodStart',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> periodStartGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'periodStart',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> periodStartLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'periodStart',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> periodStartBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'periodStart',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> recoveryMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'recoveryMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> recoveryMinutesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'recoveryMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> recoveryMinutesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'recoveryMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> recoveryMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'recoveryMinutes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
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

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel,
      QAfterFilterCondition> uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension AggregateBucketModelQueryObject on QueryBuilder<AggregateBucketModel,
    AggregateBucketModel, QFilterCondition> {}

extension AggregateBucketModelQueryLinks on QueryBuilder<AggregateBucketModel,
    AggregateBucketModel, QFilterCondition> {}

extension AggregateBucketModelQuerySortBy
    on QueryBuilder<AggregateBucketModel, AggregateBucketModel, QSortBy> {
  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByDriftMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'driftMinutes', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByDriftMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'driftMinutes', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByEventCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventCount', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByEventCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventCount', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByFinalized() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'finalized', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByFinalizedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'finalized', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByMissionMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionMinutes', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByMissionMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionMinutes', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByNeutralMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neutralMinutes', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByNeutralMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neutralMinutes', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByPeriodEnd() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'periodEnd', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByPeriodEndDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'periodEnd', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByPeriodStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'periodStart', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByPeriodStartDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'periodStart', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByRecoveryMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recoveryMinutes', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByRecoveryMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recoveryMinutes', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension AggregateBucketModelQuerySortThenBy
    on QueryBuilder<AggregateBucketModel, AggregateBucketModel, QSortThenBy> {
  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByDriftMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'driftMinutes', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByDriftMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'driftMinutes', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByEventCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventCount', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByEventCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'eventCount', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByFinalized() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'finalized', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByFinalizedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'finalized', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByMissionMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionMinutes', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByMissionMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionMinutes', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByNeutralMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neutralMinutes', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByNeutralMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'neutralMinutes', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByPeriodEnd() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'periodEnd', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByPeriodEndDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'periodEnd', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByPeriodStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'periodStart', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByPeriodStartDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'periodStart', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByRecoveryMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recoveryMinutes', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByRecoveryMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recoveryMinutes', Sort.desc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QAfterSortBy>
      thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension AggregateBucketModelQueryWhereDistinct
    on QueryBuilder<AggregateBucketModel, AggregateBucketModel, QDistinct> {
  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QDistinct>
      distinctByDriftMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'driftMinutes');
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QDistinct>
      distinctByEventCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'eventCount');
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QDistinct>
      distinctByFinalized() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'finalized');
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QDistinct>
      distinctByMissionMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'missionMinutes');
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QDistinct>
      distinctByNeutralMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'neutralMinutes');
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QDistinct>
      distinctByPeriodEnd() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'periodEnd');
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QDistinct>
      distinctByPeriodStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'periodStart');
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QDistinct>
      distinctByRecoveryMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'recoveryMinutes');
    });
  }

  QueryBuilder<AggregateBucketModel, AggregateBucketModel, QDistinct>
      distinctByUuid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension AggregateBucketModelQueryProperty on QueryBuilder<
    AggregateBucketModel, AggregateBucketModel, QQueryProperty> {
  QueryBuilder<AggregateBucketModel, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<AggregateBucketModel, int, QQueryOperations>
      driftMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'driftMinutes');
    });
  }

  QueryBuilder<AggregateBucketModel, int, QQueryOperations>
      eventCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'eventCount');
    });
  }

  QueryBuilder<AggregateBucketModel, bool, QQueryOperations>
      finalizedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'finalized');
    });
  }

  QueryBuilder<AggregateBucketModel, int, QQueryOperations>
      missionMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'missionMinutes');
    });
  }

  QueryBuilder<AggregateBucketModel, int, QQueryOperations>
      neutralMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'neutralMinutes');
    });
  }

  QueryBuilder<AggregateBucketModel, DateTime, QQueryOperations>
      periodEndProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'periodEnd');
    });
  }

  QueryBuilder<AggregateBucketModel, DateTime, QQueryOperations>
      periodStartProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'periodStart');
    });
  }

  QueryBuilder<AggregateBucketModel, int, QQueryOperations>
      recoveryMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'recoveryMinutes');
    });
  }

  QueryBuilder<AggregateBucketModel, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}
