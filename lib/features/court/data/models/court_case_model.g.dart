// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'court_case_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCourtCaseModelCollection on Isar {
  IsarCollection<CourtCaseModel> get courtCaseModels => this.collection();
}

const CourtCaseModelSchema = CollectionSchema(
  name: r'CourtCaseModel',
  id: 5828913806960447797,
  properties: {
    r'analysis': PropertySchema(
      id: 0,
      name: r'analysis',
      type: IsarType.string,
    ),
    r'claim': PropertySchema(
      id: 1,
      name: r'claim',
      type: IsarType.string,
    ),
    r'confidence': PropertySchema(
      id: 2,
      name: r'confidence',
      type: IsarType.double,
    ),
    r'createdAt': PropertySchema(
      id: 3,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'generationTier': PropertySchema(
      id: 4,
      name: r'generationTier',
      type: IsarType.byte,
      enumMap: _CourtCaseModelgenerationTierEnumValueMap,
    ),
    r'resolvedAt': PropertySchema(
      id: 5,
      name: r'resolvedAt',
      type: IsarType.dateTime,
    ),
    r'uuid': PropertySchema(
      id: 6,
      name: r'uuid',
      type: IsarType.string,
    ),
    r'verdict': PropertySchema(
      id: 7,
      name: r'verdict',
      type: IsarType.byte,
      enumMap: _CourtCaseModelverdictEnumValueMap,
    )
  },
  estimateSize: _courtCaseModelEstimateSize,
  serialize: _courtCaseModelSerialize,
  deserialize: _courtCaseModelDeserialize,
  deserializeProp: _courtCaseModelDeserializeProp,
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
    r'verdict': IndexSchema(
      id: -3314688043692978907,
      name: r'verdict',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'verdict',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _courtCaseModelGetId,
  getLinks: _courtCaseModelGetLinks,
  attach: _courtCaseModelAttach,
  version: '3.1.0+1',
);

int _courtCaseModelEstimateSize(
  CourtCaseModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.analysis;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.claim.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _courtCaseModelSerialize(
  CourtCaseModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.analysis);
  writer.writeString(offsets[1], object.claim);
  writer.writeDouble(offsets[2], object.confidence);
  writer.writeDateTime(offsets[3], object.createdAt);
  writer.writeByte(offsets[4], object.generationTier.index);
  writer.writeDateTime(offsets[5], object.resolvedAt);
  writer.writeString(offsets[6], object.uuid);
  writer.writeByte(offsets[7], object.verdict.index);
}

CourtCaseModel _courtCaseModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CourtCaseModel();
  object.analysis = reader.readStringOrNull(offsets[0]);
  object.claim = reader.readString(offsets[1]);
  object.confidence = reader.readDoubleOrNull(offsets[2]);
  object.createdAt = reader.readDateTime(offsets[3]);
  object.generationTier = _CourtCaseModelgenerationTierValueEnumMap[
          reader.readByteOrNull(offsets[4])] ??
      CourtGenerationTierModel.none;
  object.isarId = id;
  object.resolvedAt = reader.readDateTimeOrNull(offsets[5]);
  object.uuid = reader.readString(offsets[6]);
  object.verdict =
      _CourtCaseModelverdictValueEnumMap[reader.readByteOrNull(offsets[7])] ??
          CourtVerdictModel.none;
  return object;
}

P _courtCaseModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readDoubleOrNull(offset)) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (_CourtCaseModelgenerationTierValueEnumMap[
              reader.readByteOrNull(offset)] ??
          CourtGenerationTierModel.none) as P;
    case 5:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (_CourtCaseModelverdictValueEnumMap[
              reader.readByteOrNull(offset)] ??
          CourtVerdictModel.none) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _CourtCaseModelgenerationTierEnumValueMap = {
  'none': 0,
  'gemini': 1,
  'deterministic': 2,
};
const _CourtCaseModelgenerationTierValueEnumMap = {
  0: CourtGenerationTierModel.none,
  1: CourtGenerationTierModel.gemini,
  2: CourtGenerationTierModel.deterministic,
};
const _CourtCaseModelverdictEnumValueMap = {
  'none': 0,
  'proven': 1,
  'notProven': 2,
  'inconclusive': 3,
  'notSupported': 4,
};
const _CourtCaseModelverdictValueEnumMap = {
  0: CourtVerdictModel.none,
  1: CourtVerdictModel.proven,
  2: CourtVerdictModel.notProven,
  3: CourtVerdictModel.inconclusive,
  4: CourtVerdictModel.notSupported,
};

Id _courtCaseModelGetId(CourtCaseModel object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _courtCaseModelGetLinks(CourtCaseModel object) {
  return [];
}

void _courtCaseModelAttach(
    IsarCollection<dynamic> col, Id id, CourtCaseModel object) {
  object.isarId = id;
}

extension CourtCaseModelByIndex on IsarCollection<CourtCaseModel> {
  Future<CourtCaseModel?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  CourtCaseModel? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<CourtCaseModel?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<CourtCaseModel?> getAllByUuidSync(List<String> uuidValues) {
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

  Future<Id> putByUuid(CourtCaseModel object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(CourtCaseModel object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<CourtCaseModel> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<CourtCaseModel> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension CourtCaseModelQueryWhereSort
    on QueryBuilder<CourtCaseModel, CourtCaseModel, QWhere> {
  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhere> anyVerdict() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'verdict'),
      );
    });
  }
}

extension CourtCaseModelQueryWhere
    on QueryBuilder<CourtCaseModel, CourtCaseModel, QWhereClause> {
  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause> isarIdEqualTo(
      Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause>
      isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause>
      isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause> isarIdBetween(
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause> uuidEqualTo(
      String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause>
      verdictEqualTo(CourtVerdictModel verdict) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'verdict',
        value: [verdict],
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause>
      verdictNotEqualTo(CourtVerdictModel verdict) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'verdict',
              lower: [],
              upper: [verdict],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'verdict',
              lower: [verdict],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'verdict',
              lower: [verdict],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'verdict',
              lower: [],
              upper: [verdict],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause>
      verdictGreaterThan(
    CourtVerdictModel verdict, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'verdict',
        lower: [verdict],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause>
      verdictLessThan(
    CourtVerdictModel verdict, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'verdict',
        lower: [],
        upper: [verdict],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterWhereClause>
      verdictBetween(
    CourtVerdictModel lowerVerdict,
    CourtVerdictModel upperVerdict, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'verdict',
        lower: [lowerVerdict],
        includeLower: includeLower,
        upper: [upperVerdict],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CourtCaseModelQueryFilter
    on QueryBuilder<CourtCaseModel, CourtCaseModel, QFilterCondition> {
  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'analysis',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'analysis',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'analysis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'analysis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'analysis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'analysis',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'analysis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'analysis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'analysis',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'analysis',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'analysis',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      analysisIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'analysis',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      claimEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'claim',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      claimGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'claim',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      claimLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'claim',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      claimBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'claim',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      claimStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'claim',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      claimEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'claim',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      claimContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'claim',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      claimMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'claim',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      claimIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'claim',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      claimIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'claim',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      confidenceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'confidence',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      confidenceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'confidence',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      confidenceEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'confidence',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      confidenceGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'confidence',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      confidenceLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'confidence',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      confidenceBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'confidence',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      generationTierEqualTo(CourtGenerationTierModel value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'generationTier',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      generationTierGreaterThan(
    CourtGenerationTierModel value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'generationTier',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      generationTierLessThan(
    CourtGenerationTierModel value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'generationTier',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      generationTierBetween(
    CourtGenerationTierModel lower,
    CourtGenerationTierModel upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'generationTier',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      resolvedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'resolvedAt',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      resolvedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'resolvedAt',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      resolvedAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'resolvedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      resolvedAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'resolvedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      resolvedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'resolvedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      resolvedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'resolvedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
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

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      verdictEqualTo(CourtVerdictModel value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'verdict',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      verdictGreaterThan(
    CourtVerdictModel value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'verdict',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      verdictLessThan(
    CourtVerdictModel value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'verdict',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterFilterCondition>
      verdictBetween(
    CourtVerdictModel lower,
    CourtVerdictModel upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'verdict',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CourtCaseModelQueryObject
    on QueryBuilder<CourtCaseModel, CourtCaseModel, QFilterCondition> {}

extension CourtCaseModelQueryLinks
    on QueryBuilder<CourtCaseModel, CourtCaseModel, QFilterCondition> {}

extension CourtCaseModelQuerySortBy
    on QueryBuilder<CourtCaseModel, CourtCaseModel, QSortBy> {
  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> sortByAnalysis() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'analysis', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      sortByAnalysisDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'analysis', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> sortByClaim() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'claim', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> sortByClaimDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'claim', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      sortByConfidence() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confidence', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      sortByConfidenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confidence', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      sortByGenerationTier() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'generationTier', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      sortByGenerationTierDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'generationTier', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      sortByResolvedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resolvedAt', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      sortByResolvedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resolvedAt', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> sortByVerdict() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'verdict', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      sortByVerdictDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'verdict', Sort.desc);
    });
  }
}

extension CourtCaseModelQuerySortThenBy
    on QueryBuilder<CourtCaseModel, CourtCaseModel, QSortThenBy> {
  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> thenByAnalysis() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'analysis', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      thenByAnalysisDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'analysis', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> thenByClaim() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'claim', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> thenByClaimDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'claim', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      thenByConfidence() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confidence', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      thenByConfidenceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'confidence', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      thenByGenerationTier() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'generationTier', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      thenByGenerationTierDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'generationTier', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      thenByResolvedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resolvedAt', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      thenByResolvedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resolvedAt', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy> thenByVerdict() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'verdict', Sort.asc);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QAfterSortBy>
      thenByVerdictDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'verdict', Sort.desc);
    });
  }
}

extension CourtCaseModelQueryWhereDistinct
    on QueryBuilder<CourtCaseModel, CourtCaseModel, QDistinct> {
  QueryBuilder<CourtCaseModel, CourtCaseModel, QDistinct> distinctByAnalysis(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'analysis', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QDistinct> distinctByClaim(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'claim', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QDistinct>
      distinctByConfidence() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'confidence');
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QDistinct>
      distinctByGenerationTier() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'generationTier');
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QDistinct>
      distinctByResolvedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'resolvedAt');
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QDistinct> distinctByUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CourtCaseModel, CourtCaseModel, QDistinct> distinctByVerdict() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'verdict');
    });
  }
}

extension CourtCaseModelQueryProperty
    on QueryBuilder<CourtCaseModel, CourtCaseModel, QQueryProperty> {
  QueryBuilder<CourtCaseModel, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<CourtCaseModel, String?, QQueryOperations> analysisProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'analysis');
    });
  }

  QueryBuilder<CourtCaseModel, String, QQueryOperations> claimProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'claim');
    });
  }

  QueryBuilder<CourtCaseModel, double?, QQueryOperations> confidenceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'confidence');
    });
  }

  QueryBuilder<CourtCaseModel, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<CourtCaseModel, CourtGenerationTierModel, QQueryOperations>
      generationTierProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'generationTier');
    });
  }

  QueryBuilder<CourtCaseModel, DateTime?, QQueryOperations>
      resolvedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'resolvedAt');
    });
  }

  QueryBuilder<CourtCaseModel, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }

  QueryBuilder<CourtCaseModel, CourtVerdictModel, QQueryOperations>
      verdictProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'verdict');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCourtEvidenceModelCollection on Isar {
  IsarCollection<CourtEvidenceModel> get courtEvidenceModels =>
      this.collection();
}

const CourtEvidenceModelSchema = CollectionSchema(
  name: r'CourtEvidenceModel',
  id: 2268588650660364789,
  properties: {
    r'caseUuid': PropertySchema(
      id: 0,
      name: r'caseUuid',
      type: IsarType.string,
    ),
    r'description': PropertySchema(
      id: 1,
      name: r'description',
      type: IsarType.string,
    ),
    r'side': PropertySchema(
      id: 2,
      name: r'side',
      type: IsarType.byte,
      enumMap: _CourtEvidenceModelsideEnumValueMap,
    ),
    r'uuid': PropertySchema(
      id: 3,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _courtEvidenceModelEstimateSize,
  serialize: _courtEvidenceModelSerialize,
  deserialize: _courtEvidenceModelDeserialize,
  deserializeProp: _courtEvidenceModelDeserializeProp,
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
    r'caseUuid': IndexSchema(
      id: 6101681248892505391,
      name: r'caseUuid',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'caseUuid',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _courtEvidenceModelGetId,
  getLinks: _courtEvidenceModelGetLinks,
  attach: _courtEvidenceModelAttach,
  version: '3.1.0+1',
);

int _courtEvidenceModelEstimateSize(
  CourtEvidenceModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.caseUuid.length * 3;
  bytesCount += 3 + object.description.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _courtEvidenceModelSerialize(
  CourtEvidenceModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.caseUuid);
  writer.writeString(offsets[1], object.description);
  writer.writeByte(offsets[2], object.side.index);
  writer.writeString(offsets[3], object.uuid);
}

CourtEvidenceModel _courtEvidenceModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CourtEvidenceModel();
  object.caseUuid = reader.readString(offsets[0]);
  object.description = reader.readString(offsets[1]);
  object.isarId = id;
  object.side =
      _CourtEvidenceModelsideValueEnumMap[reader.readByteOrNull(offsets[2])] ??
          EvidenceSideModel.forClaim;
  object.uuid = reader.readString(offsets[3]);
  return object;
}

P _courtEvidenceModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (_CourtEvidenceModelsideValueEnumMap[
              reader.readByteOrNull(offset)] ??
          EvidenceSideModel.forClaim) as P;
    case 3:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _CourtEvidenceModelsideEnumValueMap = {
  'forClaim': 0,
  'againstClaim': 1,
};
const _CourtEvidenceModelsideValueEnumMap = {
  0: EvidenceSideModel.forClaim,
  1: EvidenceSideModel.againstClaim,
};

Id _courtEvidenceModelGetId(CourtEvidenceModel object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _courtEvidenceModelGetLinks(
    CourtEvidenceModel object) {
  return [];
}

void _courtEvidenceModelAttach(
    IsarCollection<dynamic> col, Id id, CourtEvidenceModel object) {
  object.isarId = id;
}

extension CourtEvidenceModelByIndex on IsarCollection<CourtEvidenceModel> {
  Future<CourtEvidenceModel?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  CourtEvidenceModel? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<CourtEvidenceModel?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<CourtEvidenceModel?> getAllByUuidSync(List<String> uuidValues) {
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

  Future<Id> putByUuid(CourtEvidenceModel object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(CourtEvidenceModel object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<CourtEvidenceModel> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<CourtEvidenceModel> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension CourtEvidenceModelQueryWhereSort
    on QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QWhere> {
  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterWhere>
      anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CourtEvidenceModelQueryWhere
    on QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QWhereClause> {
  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterWhereClause>
      isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterWhereClause>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterWhereClause>
      isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterWhereClause>
      isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterWhereClause>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterWhereClause>
      uuidEqualTo(String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterWhereClause>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterWhereClause>
      caseUuidEqualTo(String caseUuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'caseUuid',
        value: [caseUuid],
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterWhereClause>
      caseUuidNotEqualTo(String caseUuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseUuid',
              lower: [],
              upper: [caseUuid],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseUuid',
              lower: [caseUuid],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseUuid',
              lower: [caseUuid],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'caseUuid',
              lower: [],
              upper: [caseUuid],
              includeUpper: false,
            ));
      }
    });
  }
}

extension CourtEvidenceModelQueryFilter
    on QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QFilterCondition> {
  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      caseUuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'caseUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      caseUuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'caseUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      caseUuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'caseUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      caseUuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'caseUuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      caseUuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'caseUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      caseUuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'caseUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      caseUuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'caseUuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      caseUuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'caseUuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      caseUuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'caseUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      caseUuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'caseUuid',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      descriptionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      descriptionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      descriptionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      descriptionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'description',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      descriptionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      descriptionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      descriptionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      descriptionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'description',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      descriptionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      descriptionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      sideEqualTo(EvidenceSideModel value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'side',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      sideGreaterThan(
    EvidenceSideModel value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'side',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      sideLessThan(
    EvidenceSideModel value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'side',
        value: value,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      sideBetween(
    EvidenceSideModel lower,
    EvidenceSideModel upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'side',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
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

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension CourtEvidenceModelQueryObject
    on QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QFilterCondition> {}

extension CourtEvidenceModelQueryLinks
    on QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QFilterCondition> {}

extension CourtEvidenceModelQuerySortBy
    on QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QSortBy> {
  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      sortByCaseUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseUuid', Sort.asc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      sortByCaseUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseUuid', Sort.desc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      sortByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      sortByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      sortBySide() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'side', Sort.asc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      sortBySideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'side', Sort.desc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension CourtEvidenceModelQuerySortThenBy
    on QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QSortThenBy> {
  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      thenByCaseUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseUuid', Sort.asc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      thenByCaseUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'caseUuid', Sort.desc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      thenByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      thenByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      thenBySide() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'side', Sort.asc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      thenBySideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'side', Sort.desc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QAfterSortBy>
      thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension CourtEvidenceModelQueryWhereDistinct
    on QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QDistinct> {
  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QDistinct>
      distinctByCaseUuid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'caseUuid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QDistinct>
      distinctByDescription({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'description', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QDistinct>
      distinctBySide() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'side');
    });
  }

  QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QDistinct>
      distinctByUuid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension CourtEvidenceModelQueryProperty
    on QueryBuilder<CourtEvidenceModel, CourtEvidenceModel, QQueryProperty> {
  QueryBuilder<CourtEvidenceModel, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<CourtEvidenceModel, String, QQueryOperations>
      caseUuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'caseUuid');
    });
  }

  QueryBuilder<CourtEvidenceModel, String, QQueryOperations>
      descriptionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'description');
    });
  }

  QueryBuilder<CourtEvidenceModel, EvidenceSideModel, QQueryOperations>
      sideProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'side');
    });
  }

  QueryBuilder<CourtEvidenceModel, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}
