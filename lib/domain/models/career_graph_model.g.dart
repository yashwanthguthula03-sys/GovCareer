// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'career_graph_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCareerGraphModelCollection on Isar {
  IsarCollection<CareerGraphModel> get careerGraphModels => this.collection();
}

const CareerGraphModelSchema = CollectionSchema(
  name: r'CareerGraphModel',
  id: 508774655758109469,
  properties: {
    r'careerGoals': PropertySchema(
      id: 0,
      name: r'careerGoals',
      type: IsarType.stringList,
    ),
    r'examAttemptsJson': PropertySchema(
      id: 1,
      name: r'examAttemptsJson',
      type: IsarType.string,
    ),
    r'lastComputedAt': PropertySchema(
      id: 2,
      name: r'lastComputedAt',
      type: IsarType.dateTime,
    ),
    r'preparationStreams': PropertySchema(
      id: 3,
      name: r'preparationStreams',
      type: IsarType.stringList,
    ),
    r'sectorInterestScoresJson': PropertySchema(
      id: 4,
      name: r'sectorInterestScoresJson',
      type: IsarType.string,
    ),
    r'synced': PropertySchema(
      id: 5,
      name: r'synced',
      type: IsarType.bool,
    ),
    r'totalEventsProcessed': PropertySchema(
      id: 6,
      name: r'totalEventsProcessed',
      type: IsarType.long,
    ),
    r'trackedSectors': PropertySchema(
      id: 7,
      name: r'trackedSectors',
      type: IsarType.stringList,
    ),
    r'userId': PropertySchema(
      id: 8,
      name: r'userId',
      type: IsarType.string,
    )
  },
  estimateSize: _careerGraphModelEstimateSize,
  serialize: _careerGraphModelSerialize,
  deserialize: _careerGraphModelDeserialize,
  deserializeProp: _careerGraphModelDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'userId': IndexSchema(
      id: -2005826577402374815,
      name: r'userId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'userId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _careerGraphModelGetId,
  getLinks: _careerGraphModelGetLinks,
  attach: _careerGraphModelAttach,
  version: '3.1.0+1',
);

int _careerGraphModelEstimateSize(
  CareerGraphModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.careerGoals.length * 3;
  {
    for (var i = 0; i < object.careerGoals.length; i++) {
      final value = object.careerGoals[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.examAttemptsJson.length * 3;
  bytesCount += 3 + object.preparationStreams.length * 3;
  {
    for (var i = 0; i < object.preparationStreams.length; i++) {
      final value = object.preparationStreams[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.sectorInterestScoresJson.length * 3;
  bytesCount += 3 + object.trackedSectors.length * 3;
  {
    for (var i = 0; i < object.trackedSectors.length; i++) {
      final value = object.trackedSectors[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.userId.length * 3;
  return bytesCount;
}

void _careerGraphModelSerialize(
  CareerGraphModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeStringList(offsets[0], object.careerGoals);
  writer.writeString(offsets[1], object.examAttemptsJson);
  writer.writeDateTime(offsets[2], object.lastComputedAt);
  writer.writeStringList(offsets[3], object.preparationStreams);
  writer.writeString(offsets[4], object.sectorInterestScoresJson);
  writer.writeBool(offsets[5], object.synced);
  writer.writeLong(offsets[6], object.totalEventsProcessed);
  writer.writeStringList(offsets[7], object.trackedSectors);
  writer.writeString(offsets[8], object.userId);
}

CareerGraphModel _careerGraphModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CareerGraphModel();
  object.careerGoals = reader.readStringList(offsets[0]) ?? [];
  object.examAttemptsJson = reader.readString(offsets[1]);
  object.isarId = id;
  object.lastComputedAt = reader.readDateTime(offsets[2]);
  object.preparationStreams = reader.readStringList(offsets[3]) ?? [];
  object.sectorInterestScoresJson = reader.readString(offsets[4]);
  object.synced = reader.readBool(offsets[5]);
  object.totalEventsProcessed = reader.readLong(offsets[6]);
  object.trackedSectors = reader.readStringList(offsets[7]) ?? [];
  object.userId = reader.readString(offsets[8]);
  return object;
}

P _careerGraphModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringList(offset) ?? []) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readStringList(offset) ?? []) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readBool(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readStringList(offset) ?? []) as P;
    case 8:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _careerGraphModelGetId(CareerGraphModel object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _careerGraphModelGetLinks(CareerGraphModel object) {
  return [];
}

void _careerGraphModelAttach(
    IsarCollection<dynamic> col, Id id, CareerGraphModel object) {
  object.isarId = id;
}

extension CareerGraphModelByIndex on IsarCollection<CareerGraphModel> {
  Future<CareerGraphModel?> getByUserId(String userId) {
    return getByIndex(r'userId', [userId]);
  }

  CareerGraphModel? getByUserIdSync(String userId) {
    return getByIndexSync(r'userId', [userId]);
  }

  Future<bool> deleteByUserId(String userId) {
    return deleteByIndex(r'userId', [userId]);
  }

  bool deleteByUserIdSync(String userId) {
    return deleteByIndexSync(r'userId', [userId]);
  }

  Future<List<CareerGraphModel?>> getAllByUserId(List<String> userIdValues) {
    final values = userIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'userId', values);
  }

  List<CareerGraphModel?> getAllByUserIdSync(List<String> userIdValues) {
    final values = userIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'userId', values);
  }

  Future<int> deleteAllByUserId(List<String> userIdValues) {
    final values = userIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'userId', values);
  }

  int deleteAllByUserIdSync(List<String> userIdValues) {
    final values = userIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'userId', values);
  }

  Future<Id> putByUserId(CareerGraphModel object) {
    return putByIndex(r'userId', object);
  }

  Id putByUserIdSync(CareerGraphModel object, {bool saveLinks = true}) {
    return putByIndexSync(r'userId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUserId(List<CareerGraphModel> objects) {
    return putAllByIndex(r'userId', objects);
  }

  List<Id> putAllByUserIdSync(List<CareerGraphModel> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'userId', objects, saveLinks: saveLinks);
  }
}

extension CareerGraphModelQueryWhereSort
    on QueryBuilder<CareerGraphModel, CareerGraphModel, QWhere> {
  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CareerGraphModelQueryWhere
    on QueryBuilder<CareerGraphModel, CareerGraphModel, QWhereClause> {
  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterWhereClause>
      isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterWhereClause>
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

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterWhereClause>
      isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterWhereClause>
      isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterWhereClause>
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

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterWhereClause>
      userIdEqualTo(String userId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'userId',
        value: [userId],
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterWhereClause>
      userIdNotEqualTo(String userId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'userId',
              lower: [],
              upper: [userId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'userId',
              lower: [userId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'userId',
              lower: [userId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'userId',
              lower: [],
              upper: [userId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension CareerGraphModelQueryFilter
    on QueryBuilder<CareerGraphModel, CareerGraphModel, QFilterCondition> {
  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'careerGoals',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'careerGoals',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'careerGoals',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'careerGoals',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'careerGoals',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'careerGoals',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'careerGoals',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'careerGoals',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'careerGoals',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'careerGoals',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'careerGoals',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'careerGoals',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'careerGoals',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'careerGoals',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'careerGoals',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      careerGoalsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'careerGoals',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      examAttemptsJsonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'examAttemptsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      examAttemptsJsonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'examAttemptsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      examAttemptsJsonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'examAttemptsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      examAttemptsJsonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'examAttemptsJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      examAttemptsJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'examAttemptsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      examAttemptsJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'examAttemptsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      examAttemptsJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'examAttemptsJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      examAttemptsJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'examAttemptsJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      examAttemptsJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'examAttemptsJson',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      examAttemptsJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'examAttemptsJson',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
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

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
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

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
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

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      lastComputedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastComputedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      lastComputedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastComputedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      lastComputedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastComputedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      lastComputedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastComputedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'preparationStreams',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'preparationStreams',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'preparationStreams',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'preparationStreams',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'preparationStreams',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'preparationStreams',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'preparationStreams',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'preparationStreams',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'preparationStreams',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'preparationStreams',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'preparationStreams',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'preparationStreams',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'preparationStreams',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'preparationStreams',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'preparationStreams',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      preparationStreamsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'preparationStreams',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      sectorInterestScoresJsonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sectorInterestScoresJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      sectorInterestScoresJsonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sectorInterestScoresJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      sectorInterestScoresJsonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sectorInterestScoresJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      sectorInterestScoresJsonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sectorInterestScoresJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      sectorInterestScoresJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'sectorInterestScoresJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      sectorInterestScoresJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'sectorInterestScoresJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      sectorInterestScoresJsonContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'sectorInterestScoresJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      sectorInterestScoresJsonMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'sectorInterestScoresJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      sectorInterestScoresJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sectorInterestScoresJson',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      sectorInterestScoresJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'sectorInterestScoresJson',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      syncedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'synced',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      totalEventsProcessedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalEventsProcessed',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      totalEventsProcessedGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalEventsProcessed',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      totalEventsProcessedLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalEventsProcessed',
        value: value,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      totalEventsProcessedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalEventsProcessed',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'trackedSectors',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'trackedSectors',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'trackedSectors',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'trackedSectors',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'trackedSectors',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'trackedSectors',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'trackedSectors',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'trackedSectors',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'trackedSectors',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'trackedSectors',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'trackedSectors',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'trackedSectors',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'trackedSectors',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'trackedSectors',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'trackedSectors',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      trackedSectorsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'trackedSectors',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      userIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      userIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      userIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      userIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'userId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      userIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      userIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      userIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      userIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'userId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      userIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'userId',
        value: '',
      ));
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterFilterCondition>
      userIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'userId',
        value: '',
      ));
    });
  }
}

extension CareerGraphModelQueryObject
    on QueryBuilder<CareerGraphModel, CareerGraphModel, QFilterCondition> {}

extension CareerGraphModelQueryLinks
    on QueryBuilder<CareerGraphModel, CareerGraphModel, QFilterCondition> {}

extension CareerGraphModelQuerySortBy
    on QueryBuilder<CareerGraphModel, CareerGraphModel, QSortBy> {
  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortByExamAttemptsJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'examAttemptsJson', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortByExamAttemptsJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'examAttemptsJson', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortByLastComputedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastComputedAt', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortByLastComputedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastComputedAt', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortBySectorInterestScoresJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorInterestScoresJson', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortBySectorInterestScoresJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorInterestScoresJson', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortBySyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortByTotalEventsProcessed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEventsProcessed', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortByTotalEventsProcessedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEventsProcessed', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      sortByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension CareerGraphModelQuerySortThenBy
    on QueryBuilder<CareerGraphModel, CareerGraphModel, QSortThenBy> {
  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenByExamAttemptsJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'examAttemptsJson', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenByExamAttemptsJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'examAttemptsJson', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenByLastComputedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastComputedAt', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenByLastComputedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastComputedAt', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenBySectorInterestScoresJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorInterestScoresJson', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenBySectorInterestScoresJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorInterestScoresJson', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenBySyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenByTotalEventsProcessed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEventsProcessed', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenByTotalEventsProcessedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEventsProcessed', Sort.desc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QAfterSortBy>
      thenByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension CareerGraphModelQueryWhereDistinct
    on QueryBuilder<CareerGraphModel, CareerGraphModel, QDistinct> {
  QueryBuilder<CareerGraphModel, CareerGraphModel, QDistinct>
      distinctByCareerGoals() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'careerGoals');
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QDistinct>
      distinctByExamAttemptsJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'examAttemptsJson',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QDistinct>
      distinctByLastComputedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastComputedAt');
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QDistinct>
      distinctByPreparationStreams() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'preparationStreams');
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QDistinct>
      distinctBySectorInterestScoresJson({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sectorInterestScoresJson',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QDistinct>
      distinctBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'synced');
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QDistinct>
      distinctByTotalEventsProcessed() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalEventsProcessed');
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QDistinct>
      distinctByTrackedSectors() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'trackedSectors');
    });
  }

  QueryBuilder<CareerGraphModel, CareerGraphModel, QDistinct> distinctByUserId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'userId', caseSensitive: caseSensitive);
    });
  }
}

extension CareerGraphModelQueryProperty
    on QueryBuilder<CareerGraphModel, CareerGraphModel, QQueryProperty> {
  QueryBuilder<CareerGraphModel, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<CareerGraphModel, List<String>, QQueryOperations>
      careerGoalsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'careerGoals');
    });
  }

  QueryBuilder<CareerGraphModel, String, QQueryOperations>
      examAttemptsJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'examAttemptsJson');
    });
  }

  QueryBuilder<CareerGraphModel, DateTime, QQueryOperations>
      lastComputedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastComputedAt');
    });
  }

  QueryBuilder<CareerGraphModel, List<String>, QQueryOperations>
      preparationStreamsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'preparationStreams');
    });
  }

  QueryBuilder<CareerGraphModel, String, QQueryOperations>
      sectorInterestScoresJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sectorInterestScoresJson');
    });
  }

  QueryBuilder<CareerGraphModel, bool, QQueryOperations> syncedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'synced');
    });
  }

  QueryBuilder<CareerGraphModel, int, QQueryOperations>
      totalEventsProcessedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalEventsProcessed');
    });
  }

  QueryBuilder<CareerGraphModel, List<String>, QQueryOperations>
      trackedSectorsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'trackedSectors');
    });
  }

  QueryBuilder<CareerGraphModel, String, QQueryOperations> userIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'userId');
    });
  }
}
