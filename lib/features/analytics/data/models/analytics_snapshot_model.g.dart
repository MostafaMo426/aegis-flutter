// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_snapshot_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAnalyticsSnapshotModelCollection on Isar {
  IsarCollection<AnalyticsSnapshotModel> get analyticsSnapshotModels =>
      this.collection();
}

const AnalyticsSnapshotModelSchema = CollectionSchema(
  name: r'AnalyticsSnapshotModel',
  id: -1109410551742233221,
  properties: {
    r'createdAt': PropertySchema(
      id: 0,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'date': PropertySchema(
      id: 1,
      name: r'date',
      type: IsarType.dateTime,
    ),
    r'driftScore': PropertySchema(
      id: 2,
      name: r'driftScore',
      type: IsarType.double,
    ),
    r'missionScore': PropertySchema(
      id: 3,
      name: r'missionScore',
      type: IsarType.double,
    ),
    r'sourceBucketUuid': PropertySchema(
      id: 4,
      name: r'sourceBucketUuid',
      type: IsarType.string,
    ),
    r'totalTrackedMinutes': PropertySchema(
      id: 5,
      name: r'totalTrackedMinutes',
      type: IsarType.long,
    ),
    r'uuid': PropertySchema(
      id: 6,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _analyticsSnapshotModelEstimateSize,
  serialize: _analyticsSnapshotModelSerialize,
  deserialize: _analyticsSnapshotModelDeserialize,
  deserializeProp: _analyticsSnapshotModelDeserializeProp,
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
    r'date': IndexSchema(
      id: -7552997827385218417,
      name: r'date',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'date',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    ),
    r'sourceBucketUuid': IndexSchema(
      id: -2665986573029194469,
      name: r'sourceBucketUuid',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'sourceBucketUuid',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _analyticsSnapshotModelGetId,
  getLinks: _analyticsSnapshotModelGetLinks,
  attach: _analyticsSnapshotModelAttach,
  version: '3.1.0+1',
);

int _analyticsSnapshotModelEstimateSize(
  AnalyticsSnapshotModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.sourceBucketUuid.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _analyticsSnapshotModelSerialize(
  AnalyticsSnapshotModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.createdAt);
  writer.writeDateTime(offsets[1], object.date);
  writer.writeDouble(offsets[2], object.driftScore);
  writer.writeDouble(offsets[3], object.missionScore);
  writer.writeString(offsets[4], object.sourceBucketUuid);
  writer.writeLong(offsets[5], object.totalTrackedMinutes);
  writer.writeString(offsets[6], object.uuid);
}

AnalyticsSnapshotModel _analyticsSnapshotModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AnalyticsSnapshotModel();
  object.createdAt = reader.readDateTime(offsets[0]);
  object.date = reader.readDateTime(offsets[1]);
  object.driftScore = reader.readDouble(offsets[2]);
  object.isarId = id;
  object.missionScore = reader.readDouble(offsets[3]);
  object.sourceBucketUuid = reader.readString(offsets[4]);
  object.totalTrackedMinutes = reader.readLong(offsets[5]);
  object.uuid = reader.readString(offsets[6]);
  return object;
}

P _analyticsSnapshotModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _analyticsSnapshotModelGetId(AnalyticsSnapshotModel object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _analyticsSnapshotModelGetLinks(
    AnalyticsSnapshotModel object) {
  return [];
}

void _analyticsSnapshotModelAttach(
    IsarCollection<dynamic> col, Id id, AnalyticsSnapshotModel object) {
  object.isarId = id;
}

extension AnalyticsSnapshotModelByIndex
    on IsarCollection<AnalyticsSnapshotModel> {
  Future<AnalyticsSnapshotModel?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  AnalyticsSnapshotModel? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<AnalyticsSnapshotModel?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<AnalyticsSnapshotModel?> getAllByUuidSync(List<String> uuidValues) {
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

  Future<Id> putByUuid(AnalyticsSnapshotModel object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(AnalyticsSnapshotModel object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<AnalyticsSnapshotModel> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<AnalyticsSnapshotModel> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension AnalyticsSnapshotModelQueryWhereSort
    on QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QWhere> {
  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterWhere>
      anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterWhere>
      anyDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'date'),
      );
    });
  }
}

extension AnalyticsSnapshotModelQueryWhere on QueryBuilder<
    AnalyticsSnapshotModel, AnalyticsSnapshotModel, QWhereClause> {
  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> isarIdNotEqualTo(Id isarId) {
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> isarIdBetween(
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> uuidNotEqualTo(String uuid) {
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> dateEqualTo(DateTime date) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'date',
        value: [date],
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> dateNotEqualTo(DateTime date) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'date',
              lower: [],
              upper: [date],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'date',
              lower: [date],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'date',
              lower: [date],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'date',
              lower: [],
              upper: [date],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> dateGreaterThan(
    DateTime date, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'date',
        lower: [date],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> dateLessThan(
    DateTime date, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'date',
        lower: [],
        upper: [date],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> dateBetween(
    DateTime lowerDate,
    DateTime upperDate, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'date',
        lower: [lowerDate],
        includeLower: includeLower,
        upper: [upperDate],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> sourceBucketUuidEqualTo(String sourceBucketUuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'sourceBucketUuid',
        value: [sourceBucketUuid],
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterWhereClause> sourceBucketUuidNotEqualTo(String sourceBucketUuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'sourceBucketUuid',
              lower: [],
              upper: [sourceBucketUuid],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'sourceBucketUuid',
              lower: [sourceBucketUuid],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'sourceBucketUuid',
              lower: [sourceBucketUuid],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'sourceBucketUuid',
              lower: [],
              upper: [sourceBucketUuid],
              includeUpper: false,
            ));
      }
    });
  }
}

extension AnalyticsSnapshotModelQueryFilter on QueryBuilder<
    AnalyticsSnapshotModel, AnalyticsSnapshotModel, QFilterCondition> {
  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> createdAtGreaterThan(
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> createdAtLessThan(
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> createdAtBetween(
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> dateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> dateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> dateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> dateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'date',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> driftScoreEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'driftScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> driftScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'driftScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> driftScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'driftScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> driftScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'driftScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> missionScoreEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'missionScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> missionScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'missionScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> missionScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'missionScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> missionScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'missionScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> sourceBucketUuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sourceBucketUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> sourceBucketUuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sourceBucketUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> sourceBucketUuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sourceBucketUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> sourceBucketUuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sourceBucketUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> sourceBucketUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'sourceBucketUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> sourceBucketUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'sourceBucketUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
          QAfterFilterCondition>
      sourceBucketUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'sourceBucketUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
          QAfterFilterCondition>
      sourceBucketUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'sourceBucketUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> sourceBucketUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sourceBucketUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> sourceBucketUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'sourceBucketUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> totalTrackedMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalTrackedMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> totalTrackedMinutesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalTrackedMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> totalTrackedMinutesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalTrackedMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> totalTrackedMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalTrackedMinutes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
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

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel,
      QAfterFilterCondition> uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension AnalyticsSnapshotModelQueryObject on QueryBuilder<
    AnalyticsSnapshotModel, AnalyticsSnapshotModel, QFilterCondition> {}

extension AnalyticsSnapshotModelQueryLinks on QueryBuilder<
    AnalyticsSnapshotModel, AnalyticsSnapshotModel, QFilterCondition> {}

extension AnalyticsSnapshotModelQuerySortBy
    on QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QSortBy> {
  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByDriftScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'driftScore', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByDriftScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'driftScore', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByMissionScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionScore', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByMissionScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionScore', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortBySourceBucketUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceBucketUuid', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortBySourceBucketUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceBucketUuid', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByTotalTrackedMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalTrackedMinutes', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByTotalTrackedMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalTrackedMinutes', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension AnalyticsSnapshotModelQuerySortThenBy on QueryBuilder<
    AnalyticsSnapshotModel, AnalyticsSnapshotModel, QSortThenBy> {
  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByDriftScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'driftScore', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByDriftScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'driftScore', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByMissionScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionScore', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByMissionScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'missionScore', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenBySourceBucketUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceBucketUuid', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenBySourceBucketUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sourceBucketUuid', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByTotalTrackedMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalTrackedMinutes', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByTotalTrackedMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalTrackedMinutes', Sort.desc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QAfterSortBy>
      thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension AnalyticsSnapshotModelQueryWhereDistinct
    on QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QDistinct> {
  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QDistinct>
      distinctByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'date');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QDistinct>
      distinctByDriftScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'driftScore');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QDistinct>
      distinctByMissionScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'missionScore');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QDistinct>
      distinctBySourceBucketUuid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sourceBucketUuid',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QDistinct>
      distinctByTotalTrackedMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalTrackedMinutes');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, AnalyticsSnapshotModel, QDistinct>
      distinctByUuid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension AnalyticsSnapshotModelQueryProperty on QueryBuilder<
    AnalyticsSnapshotModel, AnalyticsSnapshotModel, QQueryProperty> {
  QueryBuilder<AnalyticsSnapshotModel, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, DateTime, QQueryOperations>
      dateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'date');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, double, QQueryOperations>
      driftScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'driftScore');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, double, QQueryOperations>
      missionScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'missionScore');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, String, QQueryOperations>
      sourceBucketUuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sourceBucketUuid');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, int, QQueryOperations>
      totalTrackedMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalTrackedMinutes');
    });
  }

  QueryBuilder<AnalyticsSnapshotModel, String, QQueryOperations>
      uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}
