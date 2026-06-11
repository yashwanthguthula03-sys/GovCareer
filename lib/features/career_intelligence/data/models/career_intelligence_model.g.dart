// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'career_intelligence_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCareerIntelligenceCollection on Isar {
  IsarCollection<CareerIntelligence> get careerIntelligences =>
      this.collection();
}

const CareerIntelligenceSchema = CollectionSchema(
  name: r'CareerIntelligence',
  id: 3121462018999232819,
  properties: {
    r'careerId': PropertySchema(
      id: 0,
      name: r'careerId',
      type: IsarType.string,
    ),
    r'competencyMatrix': PropertySchema(
      id: 1,
      name: r'competencyMatrix',
      type: IsarType.objectList,
      target: r'CompetencyNode',
    ),
    r'hardTruths': PropertySchema(
      id: 2,
      name: r'hardTruths',
      type: IsarType.stringList,
    ),
    r'idealDnaProfile': PropertySchema(
      id: 3,
      name: r'idealDnaProfile',
      type: IsarType.object,
      target: r'CareerDnaProfile',
    ),
    r'layer': PropertySchema(
      id: 4,
      name: r'layer',
      type: IsarType.string,
    ),
    r'marketIntelligence': PropertySchema(
      id: 5,
      name: r'marketIntelligence',
      type: IsarType.object,
      target: r'MarketIntelligence',
    ),
    r'progressionTimeline': PropertySchema(
      id: 6,
      name: r'progressionTimeline',
      type: IsarType.objectList,
      target: r'CareerProgressionNode',
    ),
    r'readinessEngine': PropertySchema(
      id: 7,
      name: r'readinessEngine',
      type: IsarType.object,
      target: r'ReadinessEngine',
    ),
    r'summary': PropertySchema(
      id: 8,
      name: r'summary',
      type: IsarType.string,
    ),
    r'title': PropertySchema(
      id: 9,
      name: r'title',
      type: IsarType.string,
    )
  },
  estimateSize: _careerIntelligenceEstimateSize,
  serialize: _careerIntelligenceSerialize,
  deserialize: _careerIntelligenceDeserialize,
  deserializeProp: _careerIntelligenceDeserializeProp,
  idName: r'id',
  indexes: {
    r'careerId': IndexSchema(
      id: 8511896529238945231,
      name: r'careerId',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'careerId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {
    r'MarketIntelligence': MarketIntelligenceSchema,
    r'RegionalOutlook': RegionalOutlookSchema,
    r'ReadinessEngine': ReadinessEngineSchema,
    r'CompetencyNode': CompetencyNodeSchema,
    r'CareerProgressionNode': CareerProgressionNodeSchema,
    r'CareerDnaProfile': CareerDnaProfileSchema
  },
  getId: _careerIntelligenceGetId,
  getLinks: _careerIntelligenceGetLinks,
  attach: _careerIntelligenceAttach,
  version: '3.1.0+1',
);

int _careerIntelligenceEstimateSize(
  CareerIntelligence object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.careerId.length * 3;
  bytesCount += 3 + object.competencyMatrix.length * 3;
  {
    final offsets = allOffsets[CompetencyNode]!;
    for (var i = 0; i < object.competencyMatrix.length; i++) {
      final value = object.competencyMatrix[i];
      bytesCount +=
          CompetencyNodeSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.hardTruths.length * 3;
  {
    for (var i = 0; i < object.hardTruths.length; i++) {
      final value = object.hardTruths[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 +
      CareerDnaProfileSchema.estimateSize(
          object.idealDnaProfile, allOffsets[CareerDnaProfile]!, allOffsets);
  bytesCount += 3 + object.layer.length * 3;
  bytesCount += 3 +
      MarketIntelligenceSchema.estimateSize(object.marketIntelligence,
          allOffsets[MarketIntelligence]!, allOffsets);
  bytesCount += 3 + object.progressionTimeline.length * 3;
  {
    final offsets = allOffsets[CareerProgressionNode]!;
    for (var i = 0; i < object.progressionTimeline.length; i++) {
      final value = object.progressionTimeline[i];
      bytesCount +=
          CareerProgressionNodeSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 +
      ReadinessEngineSchema.estimateSize(
          object.readinessEngine, allOffsets[ReadinessEngine]!, allOffsets);
  bytesCount += 3 + object.summary.length * 3;
  bytesCount += 3 + object.title.length * 3;
  return bytesCount;
}

void _careerIntelligenceSerialize(
  CareerIntelligence object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.careerId);
  writer.writeObjectList<CompetencyNode>(
    offsets[1],
    allOffsets,
    CompetencyNodeSchema.serialize,
    object.competencyMatrix,
  );
  writer.writeStringList(offsets[2], object.hardTruths);
  writer.writeObject<CareerDnaProfile>(
    offsets[3],
    allOffsets,
    CareerDnaProfileSchema.serialize,
    object.idealDnaProfile,
  );
  writer.writeString(offsets[4], object.layer);
  writer.writeObject<MarketIntelligence>(
    offsets[5],
    allOffsets,
    MarketIntelligenceSchema.serialize,
    object.marketIntelligence,
  );
  writer.writeObjectList<CareerProgressionNode>(
    offsets[6],
    allOffsets,
    CareerProgressionNodeSchema.serialize,
    object.progressionTimeline,
  );
  writer.writeObject<ReadinessEngine>(
    offsets[7],
    allOffsets,
    ReadinessEngineSchema.serialize,
    object.readinessEngine,
  );
  writer.writeString(offsets[8], object.summary);
  writer.writeString(offsets[9], object.title);
}

CareerIntelligence _careerIntelligenceDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CareerIntelligence();
  object.careerId = reader.readString(offsets[0]);
  object.competencyMatrix = reader.readObjectList<CompetencyNode>(
        offsets[1],
        CompetencyNodeSchema.deserialize,
        allOffsets,
        CompetencyNode(),
      ) ??
      [];
  object.hardTruths = reader.readStringList(offsets[2]) ?? [];
  object.id = id;
  object.idealDnaProfile = reader.readObjectOrNull<CareerDnaProfile>(
        offsets[3],
        CareerDnaProfileSchema.deserialize,
        allOffsets,
      ) ??
      CareerDnaProfile();
  object.layer = reader.readString(offsets[4]);
  object.marketIntelligence = reader.readObjectOrNull<MarketIntelligence>(
        offsets[5],
        MarketIntelligenceSchema.deserialize,
        allOffsets,
      ) ??
      MarketIntelligence();
  object.progressionTimeline = reader.readObjectList<CareerProgressionNode>(
        offsets[6],
        CareerProgressionNodeSchema.deserialize,
        allOffsets,
        CareerProgressionNode(),
      ) ??
      [];
  object.readinessEngine = reader.readObjectOrNull<ReadinessEngine>(
        offsets[7],
        ReadinessEngineSchema.deserialize,
        allOffsets,
      ) ??
      ReadinessEngine();
  object.summary = reader.readString(offsets[8]);
  object.title = reader.readString(offsets[9]);
  return object;
}

P _careerIntelligenceDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readObjectList<CompetencyNode>(
            offset,
            CompetencyNodeSchema.deserialize,
            allOffsets,
            CompetencyNode(),
          ) ??
          []) as P;
    case 2:
      return (reader.readStringList(offset) ?? []) as P;
    case 3:
      return (reader.readObjectOrNull<CareerDnaProfile>(
            offset,
            CareerDnaProfileSchema.deserialize,
            allOffsets,
          ) ??
          CareerDnaProfile()) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readObjectOrNull<MarketIntelligence>(
            offset,
            MarketIntelligenceSchema.deserialize,
            allOffsets,
          ) ??
          MarketIntelligence()) as P;
    case 6:
      return (reader.readObjectList<CareerProgressionNode>(
            offset,
            CareerProgressionNodeSchema.deserialize,
            allOffsets,
            CareerProgressionNode(),
          ) ??
          []) as P;
    case 7:
      return (reader.readObjectOrNull<ReadinessEngine>(
            offset,
            ReadinessEngineSchema.deserialize,
            allOffsets,
          ) ??
          ReadinessEngine()) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _careerIntelligenceGetId(CareerIntelligence object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _careerIntelligenceGetLinks(
    CareerIntelligence object) {
  return [];
}

void _careerIntelligenceAttach(
    IsarCollection<dynamic> col, Id id, CareerIntelligence object) {
  object.id = id;
}

extension CareerIntelligenceByIndex on IsarCollection<CareerIntelligence> {
  Future<CareerIntelligence?> getByCareerId(String careerId) {
    return getByIndex(r'careerId', [careerId]);
  }

  CareerIntelligence? getByCareerIdSync(String careerId) {
    return getByIndexSync(r'careerId', [careerId]);
  }

  Future<bool> deleteByCareerId(String careerId) {
    return deleteByIndex(r'careerId', [careerId]);
  }

  bool deleteByCareerIdSync(String careerId) {
    return deleteByIndexSync(r'careerId', [careerId]);
  }

  Future<List<CareerIntelligence?>> getAllByCareerId(
      List<String> careerIdValues) {
    final values = careerIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'careerId', values);
  }

  List<CareerIntelligence?> getAllByCareerIdSync(List<String> careerIdValues) {
    final values = careerIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'careerId', values);
  }

  Future<int> deleteAllByCareerId(List<String> careerIdValues) {
    final values = careerIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'careerId', values);
  }

  int deleteAllByCareerIdSync(List<String> careerIdValues) {
    final values = careerIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'careerId', values);
  }

  Future<Id> putByCareerId(CareerIntelligence object) {
    return putByIndex(r'careerId', object);
  }

  Id putByCareerIdSync(CareerIntelligence object, {bool saveLinks = true}) {
    return putByIndexSync(r'careerId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByCareerId(List<CareerIntelligence> objects) {
    return putAllByIndex(r'careerId', objects);
  }

  List<Id> putAllByCareerIdSync(List<CareerIntelligence> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'careerId', objects, saveLinks: saveLinks);
  }
}

extension CareerIntelligenceQueryWhereSort
    on QueryBuilder<CareerIntelligence, CareerIntelligence, QWhere> {
  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CareerIntelligenceQueryWhere
    on QueryBuilder<CareerIntelligence, CareerIntelligence, QWhereClause> {
  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterWhereClause>
      careerIdEqualTo(String careerId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'careerId',
        value: [careerId],
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterWhereClause>
      careerIdNotEqualTo(String careerId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'careerId',
              lower: [],
              upper: [careerId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'careerId',
              lower: [careerId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'careerId',
              lower: [careerId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'careerId',
              lower: [],
              upper: [careerId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension CareerIntelligenceQueryFilter
    on QueryBuilder<CareerIntelligence, CareerIntelligence, QFilterCondition> {
  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      careerIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'careerId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      careerIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'careerId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      careerIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'careerId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      careerIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'careerId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      careerIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'careerId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      careerIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'careerId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      careerIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'careerId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      careerIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'careerId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      careerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'careerId',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      careerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'careerId',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      competencyMatrixLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'competencyMatrix',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      competencyMatrixIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'competencyMatrix',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      competencyMatrixIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'competencyMatrix',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      competencyMatrixLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'competencyMatrix',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      competencyMatrixLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'competencyMatrix',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      competencyMatrixLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'competencyMatrix',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'hardTruths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'hardTruths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'hardTruths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'hardTruths',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'hardTruths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'hardTruths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'hardTruths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'hardTruths',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'hardTruths',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'hardTruths',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hardTruths',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hardTruths',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hardTruths',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hardTruths',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hardTruths',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      hardTruthsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hardTruths',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      layerEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'layer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      layerGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'layer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      layerLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'layer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      layerBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'layer',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      layerStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'layer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      layerEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'layer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      layerContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'layer',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      layerMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'layer',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      layerIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'layer',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      layerIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'layer',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      progressionTimelineLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'progressionTimeline',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      progressionTimelineIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'progressionTimeline',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      progressionTimelineIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'progressionTimeline',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      progressionTimelineLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'progressionTimeline',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      progressionTimelineLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'progressionTimeline',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      progressionTimelineLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'progressionTimeline',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      summaryEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'summary',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      summaryGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'summary',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      summaryLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'summary',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      summaryBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'summary',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      summaryStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'summary',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      summaryEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'summary',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      summaryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'summary',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      summaryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'summary',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      summaryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'summary',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      summaryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'summary',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      titleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'title',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      titleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      titleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      titleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      titleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'title',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'title',
        value: '',
      ));
    });
  }
}

extension CareerIntelligenceQueryObject
    on QueryBuilder<CareerIntelligence, CareerIntelligence, QFilterCondition> {
  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      competencyMatrixElement(FilterQuery<CompetencyNode> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'competencyMatrix');
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      idealDnaProfile(FilterQuery<CareerDnaProfile> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'idealDnaProfile');
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      marketIntelligence(FilterQuery<MarketIntelligence> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'marketIntelligence');
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      progressionTimelineElement(FilterQuery<CareerProgressionNode> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'progressionTimeline');
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterFilterCondition>
      readinessEngine(FilterQuery<ReadinessEngine> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'readinessEngine');
    });
  }
}

extension CareerIntelligenceQueryLinks
    on QueryBuilder<CareerIntelligence, CareerIntelligence, QFilterCondition> {}

extension CareerIntelligenceQuerySortBy
    on QueryBuilder<CareerIntelligence, CareerIntelligence, QSortBy> {
  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      sortByCareerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'careerId', Sort.asc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      sortByCareerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'careerId', Sort.desc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      sortByLayer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'layer', Sort.asc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      sortByLayerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'layer', Sort.desc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      sortBySummary() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summary', Sort.asc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      sortBySummaryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summary', Sort.desc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }
}

extension CareerIntelligenceQuerySortThenBy
    on QueryBuilder<CareerIntelligence, CareerIntelligence, QSortThenBy> {
  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      thenByCareerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'careerId', Sort.asc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      thenByCareerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'careerId', Sort.desc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      thenByLayer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'layer', Sort.asc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      thenByLayerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'layer', Sort.desc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      thenBySummary() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summary', Sort.asc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      thenBySummaryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summary', Sort.desc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QAfterSortBy>
      thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }
}

extension CareerIntelligenceQueryWhereDistinct
    on QueryBuilder<CareerIntelligence, CareerIntelligence, QDistinct> {
  QueryBuilder<CareerIntelligence, CareerIntelligence, QDistinct>
      distinctByCareerId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'careerId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QDistinct>
      distinctByHardTruths() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hardTruths');
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QDistinct>
      distinctByLayer({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'layer', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QDistinct>
      distinctBySummary({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'summary', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CareerIntelligence, CareerIntelligence, QDistinct>
      distinctByTitle({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }
}

extension CareerIntelligenceQueryProperty
    on QueryBuilder<CareerIntelligence, CareerIntelligence, QQueryProperty> {
  QueryBuilder<CareerIntelligence, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CareerIntelligence, String, QQueryOperations>
      careerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'careerId');
    });
  }

  QueryBuilder<CareerIntelligence, List<CompetencyNode>, QQueryOperations>
      competencyMatrixProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'competencyMatrix');
    });
  }

  QueryBuilder<CareerIntelligence, List<String>, QQueryOperations>
      hardTruthsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hardTruths');
    });
  }

  QueryBuilder<CareerIntelligence, CareerDnaProfile, QQueryOperations>
      idealDnaProfileProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'idealDnaProfile');
    });
  }

  QueryBuilder<CareerIntelligence, String, QQueryOperations> layerProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'layer');
    });
  }

  QueryBuilder<CareerIntelligence, MarketIntelligence, QQueryOperations>
      marketIntelligenceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'marketIntelligence');
    });
  }

  QueryBuilder<CareerIntelligence, List<CareerProgressionNode>,
      QQueryOperations> progressionTimelineProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'progressionTimeline');
    });
  }

  QueryBuilder<CareerIntelligence, ReadinessEngine, QQueryOperations>
      readinessEngineProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'readinessEngine');
    });
  }

  QueryBuilder<CareerIntelligence, String, QQueryOperations> summaryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'summary');
    });
  }

  QueryBuilder<CareerIntelligence, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const MarketIntelligenceSchema = Schema(
  name: r'MarketIntelligence',
  id: 5590682893382973679,
  properties: {
    r'aiRiskScore': PropertySchema(
      id: 0,
      name: r'aiRiskScore',
      type: IsarType.long,
    ),
    r'competitionScore': PropertySchema(
      id: 1,
      name: r'competitionScore',
      type: IsarType.long,
    ),
    r'demandScore': PropertySchema(
      id: 2,
      name: r'demandScore',
      type: IsarType.long,
    ),
    r'regionalOutlooks': PropertySchema(
      id: 3,
      name: r'regionalOutlooks',
      type: IsarType.objectList,
      target: r'RegionalOutlook',
    ),
    r'remoteAvailabilityScore': PropertySchema(
      id: 4,
      name: r'remoteAvailabilityScore',
      type: IsarType.long,
    ),
    r'salaryPotentialScore': PropertySchema(
      id: 5,
      name: r'salaryPotentialScore',
      type: IsarType.long,
    ),
    r'stabilityScore': PropertySchema(
      id: 6,
      name: r'stabilityScore',
      type: IsarType.long,
    )
  },
  estimateSize: _marketIntelligenceEstimateSize,
  serialize: _marketIntelligenceSerialize,
  deserialize: _marketIntelligenceDeserialize,
  deserializeProp: _marketIntelligenceDeserializeProp,
);

int _marketIntelligenceEstimateSize(
  MarketIntelligence object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.regionalOutlooks.length * 3;
  {
    final offsets = allOffsets[RegionalOutlook]!;
    for (var i = 0; i < object.regionalOutlooks.length; i++) {
      final value = object.regionalOutlooks[i];
      bytesCount +=
          RegionalOutlookSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  return bytesCount;
}

void _marketIntelligenceSerialize(
  MarketIntelligence object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.aiRiskScore);
  writer.writeLong(offsets[1], object.competitionScore);
  writer.writeLong(offsets[2], object.demandScore);
  writer.writeObjectList<RegionalOutlook>(
    offsets[3],
    allOffsets,
    RegionalOutlookSchema.serialize,
    object.regionalOutlooks,
  );
  writer.writeLong(offsets[4], object.remoteAvailabilityScore);
  writer.writeLong(offsets[5], object.salaryPotentialScore);
  writer.writeLong(offsets[6], object.stabilityScore);
}

MarketIntelligence _marketIntelligenceDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = MarketIntelligence();
  object.aiRiskScore = reader.readLong(offsets[0]);
  object.competitionScore = reader.readLong(offsets[1]);
  object.demandScore = reader.readLong(offsets[2]);
  object.regionalOutlooks = reader.readObjectList<RegionalOutlook>(
        offsets[3],
        RegionalOutlookSchema.deserialize,
        allOffsets,
        RegionalOutlook(),
      ) ??
      [];
  object.remoteAvailabilityScore = reader.readLong(offsets[4]);
  object.salaryPotentialScore = reader.readLong(offsets[5]);
  object.stabilityScore = reader.readLong(offsets[6]);
  return object;
}

P _marketIntelligenceDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readObjectList<RegionalOutlook>(
            offset,
            RegionalOutlookSchema.deserialize,
            allOffsets,
            RegionalOutlook(),
          ) ??
          []) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension MarketIntelligenceQueryFilter
    on QueryBuilder<MarketIntelligence, MarketIntelligence, QFilterCondition> {
  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      aiRiskScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'aiRiskScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      aiRiskScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'aiRiskScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      aiRiskScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'aiRiskScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      aiRiskScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'aiRiskScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      competitionScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'competitionScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      competitionScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'competitionScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      competitionScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'competitionScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      competitionScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'competitionScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      demandScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'demandScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      demandScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'demandScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      demandScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'demandScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      demandScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'demandScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      regionalOutlooksLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'regionalOutlooks',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      regionalOutlooksIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'regionalOutlooks',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      regionalOutlooksIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'regionalOutlooks',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      regionalOutlooksLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'regionalOutlooks',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      regionalOutlooksLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'regionalOutlooks',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      regionalOutlooksLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'regionalOutlooks',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      remoteAvailabilityScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remoteAvailabilityScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      remoteAvailabilityScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'remoteAvailabilityScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      remoteAvailabilityScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'remoteAvailabilityScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      remoteAvailabilityScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'remoteAvailabilityScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      salaryPotentialScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'salaryPotentialScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      salaryPotentialScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'salaryPotentialScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      salaryPotentialScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'salaryPotentialScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      salaryPotentialScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'salaryPotentialScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      stabilityScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stabilityScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      stabilityScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'stabilityScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      stabilityScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'stabilityScore',
        value: value,
      ));
    });
  }

  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      stabilityScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'stabilityScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension MarketIntelligenceQueryObject
    on QueryBuilder<MarketIntelligence, MarketIntelligence, QFilterCondition> {
  QueryBuilder<MarketIntelligence, MarketIntelligence, QAfterFilterCondition>
      regionalOutlooksElement(FilterQuery<RegionalOutlook> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'regionalOutlooks');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const RegionalOutlookSchema = Schema(
  name: r'RegionalOutlook',
  id: -8600654729990364943,
  properties: {
    r'outlookStatus': PropertySchema(
      id: 0,
      name: r'outlookStatus',
      type: IsarType.string,
    ),
    r'region': PropertySchema(
      id: 1,
      name: r'region',
      type: IsarType.string,
    )
  },
  estimateSize: _regionalOutlookEstimateSize,
  serialize: _regionalOutlookSerialize,
  deserialize: _regionalOutlookDeserialize,
  deserializeProp: _regionalOutlookDeserializeProp,
);

int _regionalOutlookEstimateSize(
  RegionalOutlook object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.outlookStatus.length * 3;
  bytesCount += 3 + object.region.length * 3;
  return bytesCount;
}

void _regionalOutlookSerialize(
  RegionalOutlook object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.outlookStatus);
  writer.writeString(offsets[1], object.region);
}

RegionalOutlook _regionalOutlookDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = RegionalOutlook();
  object.outlookStatus = reader.readString(offsets[0]);
  object.region = reader.readString(offsets[1]);
  return object;
}

P _regionalOutlookDeserializeProp<P>(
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
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension RegionalOutlookQueryFilter
    on QueryBuilder<RegionalOutlook, RegionalOutlook, QFilterCondition> {
  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      outlookStatusEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'outlookStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      outlookStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'outlookStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      outlookStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'outlookStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      outlookStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'outlookStatus',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      outlookStatusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'outlookStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      outlookStatusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'outlookStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      outlookStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'outlookStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      outlookStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'outlookStatus',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      outlookStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'outlookStatus',
        value: '',
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      outlookStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'outlookStatus',
        value: '',
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      regionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'region',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      regionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'region',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      regionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'region',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      regionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'region',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      regionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'region',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      regionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'region',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      regionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'region',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      regionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'region',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      regionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'region',
        value: '',
      ));
    });
  }

  QueryBuilder<RegionalOutlook, RegionalOutlook, QAfterFilterCondition>
      regionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'region',
        value: '',
      ));
    });
  }
}

extension RegionalOutlookQueryObject
    on QueryBuilder<RegionalOutlook, RegionalOutlook, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const ReadinessEngineSchema = Schema(
  name: r'ReadinessEngine',
  id: -1730145456516332639,
  properties: {
    r'communicationScore': PropertySchema(
      id: 0,
      name: r'communicationScore',
      type: IsarType.long,
    ),
    r'industryAwarenessScore': PropertySchema(
      id: 1,
      name: r'industryAwarenessScore',
      type: IsarType.long,
    ),
    r'knowledgeScore': PropertySchema(
      id: 2,
      name: r'knowledgeScore',
      type: IsarType.long,
    ),
    r'overallScore': PropertySchema(
      id: 3,
      name: r'overallScore',
      type: IsarType.long,
    ),
    r'problemSolvingScore': PropertySchema(
      id: 4,
      name: r'problemSolvingScore',
      type: IsarType.long,
    ),
    r'projectsScore': PropertySchema(
      id: 5,
      name: r'projectsScore',
      type: IsarType.long,
    ),
    r'toolsScore': PropertySchema(
      id: 6,
      name: r'toolsScore',
      type: IsarType.long,
    )
  },
  estimateSize: _readinessEngineEstimateSize,
  serialize: _readinessEngineSerialize,
  deserialize: _readinessEngineDeserialize,
  deserializeProp: _readinessEngineDeserializeProp,
);

int _readinessEngineEstimateSize(
  ReadinessEngine object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _readinessEngineSerialize(
  ReadinessEngine object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.communicationScore);
  writer.writeLong(offsets[1], object.industryAwarenessScore);
  writer.writeLong(offsets[2], object.knowledgeScore);
  writer.writeLong(offsets[3], object.overallScore);
  writer.writeLong(offsets[4], object.problemSolvingScore);
  writer.writeLong(offsets[5], object.projectsScore);
  writer.writeLong(offsets[6], object.toolsScore);
}

ReadinessEngine _readinessEngineDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ReadinessEngine();
  object.communicationScore = reader.readLong(offsets[0]);
  object.industryAwarenessScore = reader.readLong(offsets[1]);
  object.knowledgeScore = reader.readLong(offsets[2]);
  object.problemSolvingScore = reader.readLong(offsets[4]);
  object.projectsScore = reader.readLong(offsets[5]);
  object.toolsScore = reader.readLong(offsets[6]);
  return object;
}

P _readinessEngineDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension ReadinessEngineQueryFilter
    on QueryBuilder<ReadinessEngine, ReadinessEngine, QFilterCondition> {
  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      communicationScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'communicationScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      communicationScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'communicationScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      communicationScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'communicationScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      communicationScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'communicationScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      industryAwarenessScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'industryAwarenessScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      industryAwarenessScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'industryAwarenessScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      industryAwarenessScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'industryAwarenessScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      industryAwarenessScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'industryAwarenessScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      knowledgeScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'knowledgeScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      knowledgeScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'knowledgeScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      knowledgeScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'knowledgeScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      knowledgeScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'knowledgeScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      overallScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'overallScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      overallScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'overallScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      overallScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'overallScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      overallScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'overallScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      problemSolvingScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'problemSolvingScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      problemSolvingScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'problemSolvingScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      problemSolvingScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'problemSolvingScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      problemSolvingScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'problemSolvingScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      projectsScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'projectsScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      projectsScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'projectsScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      projectsScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'projectsScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      projectsScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'projectsScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      toolsScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'toolsScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      toolsScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'toolsScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      toolsScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'toolsScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReadinessEngine, ReadinessEngine, QAfterFilterCondition>
      toolsScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'toolsScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ReadinessEngineQueryObject
    on QueryBuilder<ReadinessEngine, ReadinessEngine, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const CompetencyNodeSchema = Schema(
  name: r'CompetencyNode',
  id: -7330669472769715078,
  properties: {
    r'currentLevel': PropertySchema(
      id: 0,
      name: r'currentLevel',
      type: IsarType.long,
    ),
    r'impactOnReadiness': PropertySchema(
      id: 1,
      name: r'impactOnReadiness',
      type: IsarType.double,
    ),
    r'importance': PropertySchema(
      id: 2,
      name: r'importance',
      type: IsarType.string,
    ),
    r'skillName': PropertySchema(
      id: 3,
      name: r'skillName',
      type: IsarType.string,
    ),
    r'targetLevel': PropertySchema(
      id: 4,
      name: r'targetLevel',
      type: IsarType.long,
    )
  },
  estimateSize: _competencyNodeEstimateSize,
  serialize: _competencyNodeSerialize,
  deserialize: _competencyNodeDeserialize,
  deserializeProp: _competencyNodeDeserializeProp,
);

int _competencyNodeEstimateSize(
  CompetencyNode object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.importance.length * 3;
  bytesCount += 3 + object.skillName.length * 3;
  return bytesCount;
}

void _competencyNodeSerialize(
  CompetencyNode object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.currentLevel);
  writer.writeDouble(offsets[1], object.impactOnReadiness);
  writer.writeString(offsets[2], object.importance);
  writer.writeString(offsets[3], object.skillName);
  writer.writeLong(offsets[4], object.targetLevel);
}

CompetencyNode _competencyNodeDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CompetencyNode();
  object.currentLevel = reader.readLong(offsets[0]);
  object.impactOnReadiness = reader.readDouble(offsets[1]);
  object.importance = reader.readString(offsets[2]);
  object.skillName = reader.readString(offsets[3]);
  object.targetLevel = reader.readLong(offsets[4]);
  return object;
}

P _competencyNodeDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension CompetencyNodeQueryFilter
    on QueryBuilder<CompetencyNode, CompetencyNode, QFilterCondition> {
  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      currentLevelEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'currentLevel',
        value: value,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      currentLevelGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'currentLevel',
        value: value,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      currentLevelLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'currentLevel',
        value: value,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      currentLevelBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'currentLevel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      impactOnReadinessEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'impactOnReadiness',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      impactOnReadinessGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'impactOnReadiness',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      impactOnReadinessLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'impactOnReadiness',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      impactOnReadinessBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'impactOnReadiness',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      importanceEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'importance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      importanceGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'importance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      importanceLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'importance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      importanceBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'importance',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      importanceStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'importance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      importanceEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'importance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      importanceContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'importance',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      importanceMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'importance',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      importanceIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'importance',
        value: '',
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      importanceIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'importance',
        value: '',
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      skillNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'skillName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      skillNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'skillName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      skillNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'skillName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      skillNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'skillName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      skillNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'skillName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      skillNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'skillName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      skillNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'skillName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      skillNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'skillName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      skillNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'skillName',
        value: '',
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      skillNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'skillName',
        value: '',
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      targetLevelEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'targetLevel',
        value: value,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      targetLevelGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'targetLevel',
        value: value,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      targetLevelLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'targetLevel',
        value: value,
      ));
    });
  }

  QueryBuilder<CompetencyNode, CompetencyNode, QAfterFilterCondition>
      targetLevelBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'targetLevel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CompetencyNodeQueryObject
    on QueryBuilder<CompetencyNode, CompetencyNode, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const CareerProgressionNodeSchema = Schema(
  name: r'CareerProgressionNode',
  id: -1023589263294621006,
  properties: {
    r'completedSkills': PropertySchema(
      id: 0,
      name: r'completedSkills',
      type: IsarType.stringList,
    ),
    r'completionPercentage': PropertySchema(
      id: 1,
      name: r'completionPercentage',
      type: IsarType.long,
    ),
    r'estimatedTime': PropertySchema(
      id: 2,
      name: r'estimatedTime',
      type: IsarType.string,
    ),
    r'missingSkills': PropertySchema(
      id: 3,
      name: r'missingSkills',
      type: IsarType.stringList,
    ),
    r'requiredSkills': PropertySchema(
      id: 4,
      name: r'requiredSkills',
      type: IsarType.stringList,
    ),
    r'roleTitle': PropertySchema(
      id: 5,
      name: r'roleTitle',
      type: IsarType.string,
    )
  },
  estimateSize: _careerProgressionNodeEstimateSize,
  serialize: _careerProgressionNodeSerialize,
  deserialize: _careerProgressionNodeDeserialize,
  deserializeProp: _careerProgressionNodeDeserializeProp,
);

int _careerProgressionNodeEstimateSize(
  CareerProgressionNode object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.completedSkills.length * 3;
  {
    for (var i = 0; i < object.completedSkills.length; i++) {
      final value = object.completedSkills[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.estimatedTime.length * 3;
  bytesCount += 3 + object.missingSkills.length * 3;
  {
    for (var i = 0; i < object.missingSkills.length; i++) {
      final value = object.missingSkills[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.requiredSkills.length * 3;
  {
    for (var i = 0; i < object.requiredSkills.length; i++) {
      final value = object.requiredSkills[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.roleTitle.length * 3;
  return bytesCount;
}

void _careerProgressionNodeSerialize(
  CareerProgressionNode object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeStringList(offsets[0], object.completedSkills);
  writer.writeLong(offsets[1], object.completionPercentage);
  writer.writeString(offsets[2], object.estimatedTime);
  writer.writeStringList(offsets[3], object.missingSkills);
  writer.writeStringList(offsets[4], object.requiredSkills);
  writer.writeString(offsets[5], object.roleTitle);
}

CareerProgressionNode _careerProgressionNodeDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CareerProgressionNode();
  object.completedSkills = reader.readStringList(offsets[0]) ?? [];
  object.completionPercentage = reader.readLong(offsets[1]);
  object.estimatedTime = reader.readString(offsets[2]);
  object.missingSkills = reader.readStringList(offsets[3]) ?? [];
  object.requiredSkills = reader.readStringList(offsets[4]) ?? [];
  object.roleTitle = reader.readString(offsets[5]);
  return object;
}

P _careerProgressionNodeDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringList(offset) ?? []) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readStringList(offset) ?? []) as P;
    case 4:
      return (reader.readStringList(offset) ?? []) as P;
    case 5:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension CareerProgressionNodeQueryFilter on QueryBuilder<
    CareerProgressionNode, CareerProgressionNode, QFilterCondition> {
  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completedSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'completedSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'completedSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'completedSkills',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'completedSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'completedSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
          QAfterFilterCondition>
      completedSkillsElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'completedSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
          QAfterFilterCondition>
      completedSkillsElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'completedSkills',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completedSkills',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'completedSkills',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'completedSkills',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'completedSkills',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'completedSkills',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'completedSkills',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'completedSkills',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completedSkillsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'completedSkills',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completionPercentageEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'completionPercentage',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completionPercentageGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'completionPercentage',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completionPercentageLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'completionPercentage',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> completionPercentageBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'completionPercentage',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> estimatedTimeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estimatedTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> estimatedTimeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'estimatedTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> estimatedTimeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'estimatedTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> estimatedTimeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'estimatedTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> estimatedTimeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'estimatedTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> estimatedTimeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'estimatedTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
          QAfterFilterCondition>
      estimatedTimeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'estimatedTime',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
          QAfterFilterCondition>
      estimatedTimeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'estimatedTime',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> estimatedTimeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estimatedTime',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> estimatedTimeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'estimatedTime',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'missingSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'missingSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'missingSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'missingSkills',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'missingSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'missingSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
          QAfterFilterCondition>
      missingSkillsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'missingSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
          QAfterFilterCondition>
      missingSkillsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'missingSkills',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'missingSkills',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'missingSkills',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'missingSkills',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'missingSkills',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'missingSkills',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'missingSkills',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'missingSkills',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> missingSkillsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'missingSkills',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requiredSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'requiredSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'requiredSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'requiredSkills',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'requiredSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'requiredSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
          QAfterFilterCondition>
      requiredSkillsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'requiredSkills',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
          QAfterFilterCondition>
      requiredSkillsElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'requiredSkills',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requiredSkills',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'requiredSkills',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requiredSkills',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requiredSkills',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requiredSkills',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requiredSkills',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requiredSkills',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> requiredSkillsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'requiredSkills',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> roleTitleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'roleTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> roleTitleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'roleTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> roleTitleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'roleTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> roleTitleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'roleTitle',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> roleTitleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'roleTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> roleTitleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'roleTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
          QAfterFilterCondition>
      roleTitleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'roleTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
          QAfterFilterCondition>
      roleTitleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'roleTitle',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> roleTitleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'roleTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerProgressionNode, CareerProgressionNode,
      QAfterFilterCondition> roleTitleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'roleTitle',
        value: '',
      ));
    });
  }
}

extension CareerProgressionNodeQueryObject on QueryBuilder<
    CareerProgressionNode, CareerProgressionNode, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const CareerDnaProfileSchema = Schema(
  name: r'CareerDnaProfile',
  id: 4793563138340142713,
  properties: {
    r'analytical': PropertySchema(
      id: 0,
      name: r'analytical',
      type: IsarType.long,
    ),
    r'builder': PropertySchema(
      id: 1,
      name: r'builder',
      type: IsarType.long,
    ),
    r'communication': PropertySchema(
      id: 2,
      name: r'communication',
      type: IsarType.long,
    ),
    r'creative': PropertySchema(
      id: 3,
      name: r'creative',
      type: IsarType.long,
    ),
    r'execution': PropertySchema(
      id: 4,
      name: r'execution',
      type: IsarType.long,
    ),
    r'leadership': PropertySchema(
      id: 5,
      name: r'leadership',
      type: IsarType.long,
    ),
    r'research': PropertySchema(
      id: 6,
      name: r'research',
      type: IsarType.long,
    )
  },
  estimateSize: _careerDnaProfileEstimateSize,
  serialize: _careerDnaProfileSerialize,
  deserialize: _careerDnaProfileDeserialize,
  deserializeProp: _careerDnaProfileDeserializeProp,
);

int _careerDnaProfileEstimateSize(
  CareerDnaProfile object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _careerDnaProfileSerialize(
  CareerDnaProfile object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.analytical);
  writer.writeLong(offsets[1], object.builder);
  writer.writeLong(offsets[2], object.communication);
  writer.writeLong(offsets[3], object.creative);
  writer.writeLong(offsets[4], object.execution);
  writer.writeLong(offsets[5], object.leadership);
  writer.writeLong(offsets[6], object.research);
}

CareerDnaProfile _careerDnaProfileDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CareerDnaProfile();
  object.analytical = reader.readLong(offsets[0]);
  object.builder = reader.readLong(offsets[1]);
  object.communication = reader.readLong(offsets[2]);
  object.creative = reader.readLong(offsets[3]);
  object.execution = reader.readLong(offsets[4]);
  object.leadership = reader.readLong(offsets[5]);
  object.research = reader.readLong(offsets[6]);
  return object;
}

P _careerDnaProfileDeserializeProp<P>(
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
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension CareerDnaProfileQueryFilter
    on QueryBuilder<CareerDnaProfile, CareerDnaProfile, QFilterCondition> {
  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      analyticalEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'analytical',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      analyticalGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'analytical',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      analyticalLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'analytical',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      analyticalBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'analytical',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      builderEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'builder',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      builderGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'builder',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      builderLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'builder',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      builderBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'builder',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      communicationEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'communication',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      communicationGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'communication',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      communicationLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'communication',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      communicationBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'communication',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      creativeEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'creative',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      creativeGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'creative',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      creativeLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'creative',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      creativeBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'creative',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      executionEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'execution',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      executionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'execution',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      executionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'execution',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      executionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'execution',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      leadershipEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'leadership',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      leadershipGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'leadership',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      leadershipLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'leadership',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      leadershipBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'leadership',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      researchEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'research',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      researchGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'research',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      researchLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'research',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerDnaProfile, CareerDnaProfile, QAfterFilterCondition>
      researchBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'research',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CareerDnaProfileQueryObject
    on QueryBuilder<CareerDnaProfile, CareerDnaProfile, QFilterCondition> {}
