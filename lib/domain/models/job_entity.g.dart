// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_entity.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetJobEntityCollection on Isar {
  IsarCollection<JobEntity> get jobEntitys => this.collection();
}

const JobEntitySchema = CollectionSchema(
  name: r'JobEntity',
  id: -339761326790797405,
  properties: {
    r'admitCardDate': PropertySchema(
      id: 0,
      name: r'admitCardDate',
      type: IsarType.dateTime,
    ),
    r'applicationLastDate': PropertySchema(
      id: 1,
      name: r'applicationLastDate',
      type: IsarType.dateTime,
    ),
    r'applicationStartDate': PropertySchema(
      id: 2,
      name: r'applicationStartDate',
      type: IsarType.dateTime,
    ),
    r'applicationUrl': PropertySchema(
      id: 3,
      name: r'applicationUrl',
      type: IsarType.string,
    ),
    r'competitionIndex': PropertySchema(
      id: 4,
      name: r'competitionIndex',
      type: IsarType.string,
    ),
    r'dataConfidenceScore': PropertySchema(
      id: 5,
      name: r'dataConfidenceScore',
      type: IsarType.long,
    ),
    r'eligibility': PropertySchema(
      id: 6,
      name: r'eligibility',
      type: IsarType.objectList,
      target: r'JobEligibilityEntity',
    ),
    r'examDate': PropertySchema(
      id: 7,
      name: r'examDate',
      type: IsarType.dateTime,
    ),
    r'id': PropertySchema(
      id: 8,
      name: r'id',
      type: IsarType.string,
    ),
    r'isVerified': PropertySchema(
      id: 9,
      name: r'isVerified',
      type: IsarType.bool,
    ),
    r'maxAge': PropertySchema(
      id: 10,
      name: r'maxAge',
      type: IsarType.long,
    ),
    r'minAge': PropertySchema(
      id: 11,
      name: r'minAge',
      type: IsarType.long,
    ),
    r'notificationPdfUrl': PropertySchema(
      id: 12,
      name: r'notificationPdfUrl',
      type: IsarType.string,
    ),
    r'payScale': PropertySchema(
      id: 13,
      name: r'payScale',
      type: IsarType.string,
    ),
    r'qualificationKey': PropertySchema(
      id: 14,
      name: r'qualificationKey',
      type: IsarType.string,
    ),
    r'recruitingBody': PropertySchema(
      id: 15,
      name: r'recruitingBody',
      type: IsarType.object,
      target: r'RecruitingBodyModel',
    ),
    r'recruitmentStatus': PropertySchema(
      id: 16,
      name: r'recruitmentStatus',
      type: IsarType.string,
    ),
    r'requiredQualification': PropertySchema(
      id: 17,
      name: r'requiredQualification',
      type: IsarType.string,
    ),
    r'resultDate': PropertySchema(
      id: 18,
      name: r'resultDate',
      type: IsarType.dateTime,
    ),
    r'sectorKey': PropertySchema(
      id: 19,
      name: r'sectorKey',
      type: IsarType.string,
    ),
    r'shortTitle': PropertySchema(
      id: 20,
      name: r'shortTitle',
      type: IsarType.string,
    ),
    r'stateScope': PropertySchema(
      id: 21,
      name: r'stateScope',
      type: IsarType.string,
    ),
    r'taxonomies': PropertySchema(
      id: 22,
      name: r'taxonomies',
      type: IsarType.objectList,
      target: r'TaxonomyModel',
    ),
    r'title': PropertySchema(
      id: 23,
      name: r'title',
      type: IsarType.string,
    ),
    r'totalVacancies': PropertySchema(
      id: 24,
      name: r'totalVacancies',
      type: IsarType.long,
    ),
    r'updatedDate': PropertySchema(
      id: 25,
      name: r'updatedDate',
      type: IsarType.dateTime,
    ),
    r'vacancies': PropertySchema(
      id: 26,
      name: r'vacancies',
      type: IsarType.objectList,
      target: r'JobVacancyEntity',
    ),
    r'vacancyEws': PropertySchema(
      id: 27,
      name: r'vacancyEws',
      type: IsarType.long,
    ),
    r'vacancyObc': PropertySchema(
      id: 28,
      name: r'vacancyObc',
      type: IsarType.long,
    ),
    r'vacancySc': PropertySchema(
      id: 29,
      name: r'vacancySc',
      type: IsarType.long,
    ),
    r'vacancySt': PropertySchema(
      id: 30,
      name: r'vacancySt',
      type: IsarType.long,
    ),
    r'vacancyUr': PropertySchema(
      id: 31,
      name: r'vacancyUr',
      type: IsarType.long,
    )
  },
  estimateSize: _jobEntityEstimateSize,
  serialize: _jobEntitySerialize,
  deserialize: _jobEntityDeserialize,
  deserializeProp: _jobEntityDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'id': IndexSchema(
      id: -3268401673993471357,
      name: r'id',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'id',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {
    r'RecruitingBodyModel': RecruitingBodyModelSchema,
    r'TaxonomyModel': TaxonomyModelSchema,
    r'JobEligibilityEntity': JobEligibilityEntitySchema,
    r'JobVacancyEntity': JobVacancyEntitySchema
  },
  getId: _jobEntityGetId,
  getLinks: _jobEntityGetLinks,
  attach: _jobEntityAttach,
  version: '3.1.0+1',
);

int _jobEntityEstimateSize(
  JobEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.applicationUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.competitionIndex.length * 3;
  bytesCount += 3 + object.eligibility.length * 3;
  {
    final offsets = allOffsets[JobEligibilityEntity]!;
    for (var i = 0; i < object.eligibility.length; i++) {
      final value = object.eligibility[i];
      bytesCount +=
          JobEligibilityEntitySchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.id.length * 3;
  {
    final value = object.notificationPdfUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.payScale;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.qualificationKey;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.recruitingBody;
    if (value != null) {
      bytesCount += 3 +
          RecruitingBodyModelSchema.estimateSize(
              value, allOffsets[RecruitingBodyModel]!, allOffsets);
    }
  }
  bytesCount += 3 + object.recruitmentStatus.length * 3;
  {
    final value = object.requiredQualification;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.sectorKey;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.shortTitle;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.stateScope;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.taxonomies.length * 3;
  {
    final offsets = allOffsets[TaxonomyModel]!;
    for (var i = 0; i < object.taxonomies.length; i++) {
      final value = object.taxonomies[i];
      bytesCount +=
          TaxonomyModelSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.title.length * 3;
  bytesCount += 3 + object.vacancies.length * 3;
  {
    final offsets = allOffsets[JobVacancyEntity]!;
    for (var i = 0; i < object.vacancies.length; i++) {
      final value = object.vacancies[i];
      bytesCount +=
          JobVacancyEntitySchema.estimateSize(value, offsets, allOffsets);
    }
  }
  return bytesCount;
}

void _jobEntitySerialize(
  JobEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.admitCardDate);
  writer.writeDateTime(offsets[1], object.applicationLastDate);
  writer.writeDateTime(offsets[2], object.applicationStartDate);
  writer.writeString(offsets[3], object.applicationUrl);
  writer.writeString(offsets[4], object.competitionIndex);
  writer.writeLong(offsets[5], object.dataConfidenceScore);
  writer.writeObjectList<JobEligibilityEntity>(
    offsets[6],
    allOffsets,
    JobEligibilityEntitySchema.serialize,
    object.eligibility,
  );
  writer.writeDateTime(offsets[7], object.examDate);
  writer.writeString(offsets[8], object.id);
  writer.writeBool(offsets[9], object.isVerified);
  writer.writeLong(offsets[10], object.maxAge);
  writer.writeLong(offsets[11], object.minAge);
  writer.writeString(offsets[12], object.notificationPdfUrl);
  writer.writeString(offsets[13], object.payScale);
  writer.writeString(offsets[14], object.qualificationKey);
  writer.writeObject<RecruitingBodyModel>(
    offsets[15],
    allOffsets,
    RecruitingBodyModelSchema.serialize,
    object.recruitingBody,
  );
  writer.writeString(offsets[16], object.recruitmentStatus);
  writer.writeString(offsets[17], object.requiredQualification);
  writer.writeDateTime(offsets[18], object.resultDate);
  writer.writeString(offsets[19], object.sectorKey);
  writer.writeString(offsets[20], object.shortTitle);
  writer.writeString(offsets[21], object.stateScope);
  writer.writeObjectList<TaxonomyModel>(
    offsets[22],
    allOffsets,
    TaxonomyModelSchema.serialize,
    object.taxonomies,
  );
  writer.writeString(offsets[23], object.title);
  writer.writeLong(offsets[24], object.totalVacancies);
  writer.writeDateTime(offsets[25], object.updatedDate);
  writer.writeObjectList<JobVacancyEntity>(
    offsets[26],
    allOffsets,
    JobVacancyEntitySchema.serialize,
    object.vacancies,
  );
  writer.writeLong(offsets[27], object.vacancyEws);
  writer.writeLong(offsets[28], object.vacancyObc);
  writer.writeLong(offsets[29], object.vacancySc);
  writer.writeLong(offsets[30], object.vacancySt);
  writer.writeLong(offsets[31], object.vacancyUr);
}

JobEntity _jobEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = JobEntity(
    admitCardDate: reader.readDateTimeOrNull(offsets[0]),
    applicationLastDate: reader.readDateTimeOrNull(offsets[1]),
    applicationStartDate: reader.readDateTimeOrNull(offsets[2]),
    applicationUrl: reader.readStringOrNull(offsets[3]),
    competitionIndex: reader.readString(offsets[4]),
    dataConfidenceScore: reader.readLongOrNull(offsets[5]),
    eligibility: reader.readObjectList<JobEligibilityEntity>(
          offsets[6],
          JobEligibilityEntitySchema.deserialize,
          allOffsets,
          JobEligibilityEntity(),
        ) ??
        [],
    examDate: reader.readDateTimeOrNull(offsets[7]),
    id: reader.readString(offsets[8]),
    isVerified: reader.readBoolOrNull(offsets[9]) ?? false,
    maxAge: reader.readLongOrNull(offsets[10]),
    minAge: reader.readLongOrNull(offsets[11]),
    notificationPdfUrl: reader.readStringOrNull(offsets[12]),
    payScale: reader.readStringOrNull(offsets[13]),
    qualificationKey: reader.readStringOrNull(offsets[14]),
    recruitingBody: reader.readObjectOrNull<RecruitingBodyModel>(
      offsets[15],
      RecruitingBodyModelSchema.deserialize,
      allOffsets,
    ),
    recruitmentStatus: reader.readString(offsets[16]),
    requiredQualification: reader.readStringOrNull(offsets[17]),
    resultDate: reader.readDateTimeOrNull(offsets[18]),
    sectorKey: reader.readStringOrNull(offsets[19]),
    shortTitle: reader.readStringOrNull(offsets[20]),
    stateScope: reader.readStringOrNull(offsets[21]),
    taxonomies: reader.readObjectList<TaxonomyModel>(
          offsets[22],
          TaxonomyModelSchema.deserialize,
          allOffsets,
          TaxonomyModel(),
        ) ??
        const [],
    title: reader.readString(offsets[23]),
    totalVacancies: reader.readLongOrNull(offsets[24]),
    updatedDate: reader.readDateTime(offsets[25]),
    vacancies: reader.readObjectList<JobVacancyEntity>(
          offsets[26],
          JobVacancyEntitySchema.deserialize,
          allOffsets,
          JobVacancyEntity(),
        ) ??
        [],
    vacancyEws: reader.readLongOrNull(offsets[27]),
    vacancyObc: reader.readLongOrNull(offsets[28]),
    vacancySc: reader.readLongOrNull(offsets[29]),
    vacancySt: reader.readLongOrNull(offsets[30]),
    vacancyUr: reader.readLongOrNull(offsets[31]),
  );
  object.isarId = id;
  return object;
}

P _jobEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLongOrNull(offset)) as P;
    case 6:
      return (reader.readObjectList<JobEligibilityEntity>(
            offset,
            JobEligibilityEntitySchema.deserialize,
            allOffsets,
            JobEligibilityEntity(),
          ) ??
          []) as P;
    case 7:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readBoolOrNull(offset) ?? false) as P;
    case 10:
      return (reader.readLongOrNull(offset)) as P;
    case 11:
      return (reader.readLongOrNull(offset)) as P;
    case 12:
      return (reader.readStringOrNull(offset)) as P;
    case 13:
      return (reader.readStringOrNull(offset)) as P;
    case 14:
      return (reader.readStringOrNull(offset)) as P;
    case 15:
      return (reader.readObjectOrNull<RecruitingBodyModel>(
        offset,
        RecruitingBodyModelSchema.deserialize,
        allOffsets,
      )) as P;
    case 16:
      return (reader.readString(offset)) as P;
    case 17:
      return (reader.readStringOrNull(offset)) as P;
    case 18:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 19:
      return (reader.readStringOrNull(offset)) as P;
    case 20:
      return (reader.readStringOrNull(offset)) as P;
    case 21:
      return (reader.readStringOrNull(offset)) as P;
    case 22:
      return (reader.readObjectList<TaxonomyModel>(
            offset,
            TaxonomyModelSchema.deserialize,
            allOffsets,
            TaxonomyModel(),
          ) ??
          const []) as P;
    case 23:
      return (reader.readString(offset)) as P;
    case 24:
      return (reader.readLongOrNull(offset)) as P;
    case 25:
      return (reader.readDateTime(offset)) as P;
    case 26:
      return (reader.readObjectList<JobVacancyEntity>(
            offset,
            JobVacancyEntitySchema.deserialize,
            allOffsets,
            JobVacancyEntity(),
          ) ??
          []) as P;
    case 27:
      return (reader.readLongOrNull(offset)) as P;
    case 28:
      return (reader.readLongOrNull(offset)) as P;
    case 29:
      return (reader.readLongOrNull(offset)) as P;
    case 30:
      return (reader.readLongOrNull(offset)) as P;
    case 31:
      return (reader.readLongOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _jobEntityGetId(JobEntity object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _jobEntityGetLinks(JobEntity object) {
  return [];
}

void _jobEntityAttach(IsarCollection<dynamic> col, Id id, JobEntity object) {
  object.isarId = id;
}

extension JobEntityByIndex on IsarCollection<JobEntity> {
  Future<JobEntity?> getById(String id) {
    return getByIndex(r'id', [id]);
  }

  JobEntity? getByIdSync(String id) {
    return getByIndexSync(r'id', [id]);
  }

  Future<bool> deleteById(String id) {
    return deleteByIndex(r'id', [id]);
  }

  bool deleteByIdSync(String id) {
    return deleteByIndexSync(r'id', [id]);
  }

  Future<List<JobEntity?>> getAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndex(r'id', values);
  }

  List<JobEntity?> getAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'id', values);
  }

  Future<int> deleteAllById(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'id', values);
  }

  int deleteAllByIdSync(List<String> idValues) {
    final values = idValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'id', values);
  }

  Future<Id> putById(JobEntity object) {
    return putByIndex(r'id', object);
  }

  Id putByIdSync(JobEntity object, {bool saveLinks = true}) {
    return putByIndexSync(r'id', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllById(List<JobEntity> objects) {
    return putAllByIndex(r'id', objects);
  }

  List<Id> putAllByIdSync(List<JobEntity> objects, {bool saveLinks = true}) {
    return putAllByIndexSync(r'id', objects, saveLinks: saveLinks);
  }
}

extension JobEntityQueryWhereSort
    on QueryBuilder<JobEntity, JobEntity, QWhere> {
  QueryBuilder<JobEntity, JobEntity, QAfterWhere> anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension JobEntityQueryWhere
    on QueryBuilder<JobEntity, JobEntity, QWhereClause> {
  QueryBuilder<JobEntity, JobEntity, QAfterWhereClause> isarIdEqualTo(
      Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterWhereClause> isarIdNotEqualTo(
      Id isarId) {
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

  QueryBuilder<JobEntity, JobEntity, QAfterWhereClause> isarIdGreaterThan(
      Id isarId,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterWhereClause> isarIdLessThan(
      Id isarId,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterWhereClause> isarIdBetween(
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

  QueryBuilder<JobEntity, JobEntity, QAfterWhereClause> idEqualTo(String id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'id',
        value: [id],
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterWhereClause> idNotEqualTo(
      String id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'id',
              lower: [],
              upper: [id],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'id',
              lower: [id],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'id',
              lower: [id],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'id',
              lower: [],
              upper: [id],
              includeUpper: false,
            ));
      }
    });
  }
}

extension JobEntityQueryFilter
    on QueryBuilder<JobEntity, JobEntity, QFilterCondition> {
  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      admitCardDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'admitCardDate',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      admitCardDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'admitCardDate',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      admitCardDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'admitCardDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      admitCardDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'admitCardDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      admitCardDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'admitCardDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      admitCardDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'admitCardDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationLastDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'applicationLastDate',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationLastDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'applicationLastDate',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationLastDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'applicationLastDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationLastDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'applicationLastDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationLastDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'applicationLastDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationLastDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'applicationLastDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationStartDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'applicationStartDate',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationStartDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'applicationStartDate',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationStartDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'applicationStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationStartDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'applicationStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationStartDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'applicationStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationStartDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'applicationStartDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'applicationUrl',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'applicationUrl',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'applicationUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'applicationUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'applicationUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'applicationUrl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'applicationUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'applicationUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'applicationUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'applicationUrl',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'applicationUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      applicationUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'applicationUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      competitionIndexEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'competitionIndex',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      competitionIndexGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'competitionIndex',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      competitionIndexLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'competitionIndex',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      competitionIndexBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'competitionIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      competitionIndexStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'competitionIndex',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      competitionIndexEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'competitionIndex',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      competitionIndexContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'competitionIndex',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      competitionIndexMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'competitionIndex',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      competitionIndexIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'competitionIndex',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      competitionIndexIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'competitionIndex',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      dataConfidenceScoreIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'dataConfidenceScore',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      dataConfidenceScoreIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'dataConfidenceScore',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      dataConfidenceScoreEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dataConfidenceScore',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      dataConfidenceScoreGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dataConfidenceScore',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      dataConfidenceScoreLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dataConfidenceScore',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      dataConfidenceScoreBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dataConfidenceScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      eligibilityLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'eligibility',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      eligibilityIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'eligibility',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      eligibilityIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'eligibility',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      eligibilityLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'eligibility',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      eligibilityLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'eligibility',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      eligibilityLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'eligibility',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> examDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'examDate',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      examDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'examDate',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> examDateEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'examDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> examDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'examDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> examDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'examDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> examDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'examDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> idEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> idGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> idLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> idBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> idStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> idEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> idContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'id',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> idMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'id',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> idIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> idIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'id',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> isVerifiedEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isVerified',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> isarIdEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> isarIdGreaterThan(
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

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> isarIdLessThan(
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

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> isarIdBetween(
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

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> maxAgeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'maxAge',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> maxAgeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'maxAge',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> maxAgeEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maxAge',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> maxAgeGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'maxAge',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> maxAgeLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'maxAge',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> maxAgeBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'maxAge',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> minAgeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'minAge',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> minAgeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'minAge',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> minAgeEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'minAge',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> minAgeGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'minAge',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> minAgeLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'minAge',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> minAgeBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'minAge',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notificationPdfUrl',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notificationPdfUrl',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notificationPdfUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'notificationPdfUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'notificationPdfUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'notificationPdfUrl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'notificationPdfUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'notificationPdfUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'notificationPdfUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'notificationPdfUrl',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notificationPdfUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      notificationPdfUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'notificationPdfUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> payScaleIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'payScale',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      payScaleIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'payScale',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> payScaleEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'payScale',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> payScaleGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'payScale',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> payScaleLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'payScale',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> payScaleBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'payScale',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> payScaleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'payScale',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> payScaleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'payScale',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> payScaleContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'payScale',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> payScaleMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'payScale',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> payScaleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'payScale',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      payScaleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'payScale',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'qualificationKey',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'qualificationKey',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'qualificationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'qualificationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'qualificationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'qualificationKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'qualificationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'qualificationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'qualificationKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'qualificationKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'qualificationKey',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      qualificationKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'qualificationKey',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitingBodyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'recruitingBody',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitingBodyIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'recruitingBody',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitmentStatusEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'recruitmentStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitmentStatusGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'recruitmentStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitmentStatusLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'recruitmentStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitmentStatusBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'recruitmentStatus',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitmentStatusStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'recruitmentStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitmentStatusEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'recruitmentStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitmentStatusContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'recruitmentStatus',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitmentStatusMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'recruitmentStatus',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitmentStatusIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'recruitmentStatus',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      recruitmentStatusIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'recruitmentStatus',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'requiredQualification',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'requiredQualification',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requiredQualification',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'requiredQualification',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'requiredQualification',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'requiredQualification',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'requiredQualification',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'requiredQualification',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'requiredQualification',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'requiredQualification',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requiredQualification',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      requiredQualificationIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'requiredQualification',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> resultDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'resultDate',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      resultDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'resultDate',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> resultDateEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'resultDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      resultDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'resultDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> resultDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'resultDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> resultDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'resultDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> sectorKeyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'sectorKey',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      sectorKeyIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'sectorKey',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> sectorKeyEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sectorKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      sectorKeyGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sectorKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> sectorKeyLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sectorKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> sectorKeyBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sectorKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> sectorKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'sectorKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> sectorKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'sectorKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> sectorKeyContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'sectorKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> sectorKeyMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'sectorKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> sectorKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sectorKey',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      sectorKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'sectorKey',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> shortTitleIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'shortTitle',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      shortTitleIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'shortTitle',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> shortTitleEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shortTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      shortTitleGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'shortTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> shortTitleLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'shortTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> shortTitleBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'shortTitle',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      shortTitleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'shortTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> shortTitleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'shortTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> shortTitleContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'shortTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> shortTitleMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'shortTitle',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      shortTitleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shortTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      shortTitleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'shortTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> stateScopeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'stateScope',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      stateScopeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'stateScope',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> stateScopeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stateScope',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      stateScopeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'stateScope',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> stateScopeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'stateScope',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> stateScopeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'stateScope',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      stateScopeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'stateScope',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> stateScopeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'stateScope',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> stateScopeContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'stateScope',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> stateScopeMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'stateScope',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      stateScopeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'stateScope',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      stateScopeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'stateScope',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      taxonomiesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'taxonomies',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      taxonomiesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'taxonomies',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      taxonomiesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'taxonomies',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      taxonomiesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'taxonomies',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      taxonomiesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'taxonomies',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      taxonomiesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'taxonomies',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> titleEqualTo(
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

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> titleGreaterThan(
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

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> titleLessThan(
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

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> titleBetween(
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

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> titleStartsWith(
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

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> titleEndsWith(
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

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> titleContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> titleMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'title',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      totalVacanciesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'totalVacancies',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      totalVacanciesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'totalVacancies',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      totalVacanciesEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalVacancies',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      totalVacanciesGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalVacancies',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      totalVacanciesLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalVacancies',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      totalVacanciesBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalVacancies',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> updatedDateEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      updatedDateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'updatedDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> updatedDateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'updatedDate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> updatedDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'updatedDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacanciesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'vacancies',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacanciesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'vacancies',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacanciesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'vacancies',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacanciesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'vacancies',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacanciesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'vacancies',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacanciesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'vacancies',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyEwsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'vacancyEws',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacancyEwsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'vacancyEws',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyEwsEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vacancyEws',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacancyEwsGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'vacancyEws',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyEwsLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'vacancyEws',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyEwsBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'vacancyEws',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyObcIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'vacancyObc',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacancyObcIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'vacancyObc',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyObcEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vacancyObc',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacancyObcGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'vacancyObc',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyObcLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'vacancyObc',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyObcBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'vacancyObc',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyScIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'vacancySc',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacancyScIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'vacancySc',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyScEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vacancySc',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacancyScGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'vacancySc',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyScLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'vacancySc',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyScBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'vacancySc',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyStIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'vacancySt',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacancyStIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'vacancySt',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyStEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vacancySt',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacancyStGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'vacancySt',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyStLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'vacancySt',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyStBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'vacancySt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyUrIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'vacancyUr',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacancyUrIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'vacancyUr',
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyUrEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'vacancyUr',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition>
      vacancyUrGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'vacancyUr',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyUrLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'vacancyUr',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacancyUrBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'vacancyUr',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension JobEntityQueryObject
    on QueryBuilder<JobEntity, JobEntity, QFilterCondition> {
  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> eligibilityElement(
      FilterQuery<JobEligibilityEntity> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'eligibility');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> recruitingBody(
      FilterQuery<RecruitingBodyModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'recruitingBody');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> taxonomiesElement(
      FilterQuery<TaxonomyModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'taxonomies');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterFilterCondition> vacanciesElement(
      FilterQuery<JobVacancyEntity> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'vacancies');
    });
  }
}

extension JobEntityQueryLinks
    on QueryBuilder<JobEntity, JobEntity, QFilterCondition> {}

extension JobEntityQuerySortBy on QueryBuilder<JobEntity, JobEntity, QSortBy> {
  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByAdmitCardDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'admitCardDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByAdmitCardDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'admitCardDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByApplicationLastDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationLastDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      sortByApplicationLastDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationLastDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      sortByApplicationStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationStartDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      sortByApplicationStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationStartDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByApplicationUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationUrl', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByApplicationUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationUrl', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByCompetitionIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'competitionIndex', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      sortByCompetitionIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'competitionIndex', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByDataConfidenceScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataConfidenceScore', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      sortByDataConfidenceScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataConfidenceScore', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByExamDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'examDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByExamDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'examDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByIsVerified() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isVerified', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByIsVerifiedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isVerified', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByMaxAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxAge', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByMaxAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxAge', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByMinAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minAge', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByMinAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minAge', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByNotificationPdfUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificationPdfUrl', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      sortByNotificationPdfUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificationPdfUrl', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByPayScale() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'payScale', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByPayScaleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'payScale', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByQualificationKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualificationKey', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      sortByQualificationKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualificationKey', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByRecruitmentStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recruitmentStatus', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      sortByRecruitmentStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recruitmentStatus', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      sortByRequiredQualification() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredQualification', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      sortByRequiredQualificationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredQualification', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByResultDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resultDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByResultDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resultDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortBySectorKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorKey', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortBySectorKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorKey', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByShortTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shortTitle', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByShortTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shortTitle', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByStateScope() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stateScope', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByStateScopeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stateScope', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByTotalVacancies() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalVacancies', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByTotalVacanciesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalVacancies', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByUpdatedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByUpdatedDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByVacancyEws() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyEws', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByVacancyEwsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyEws', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByVacancyObc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyObc', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByVacancyObcDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyObc', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByVacancySc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancySc', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByVacancyScDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancySc', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByVacancySt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancySt', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByVacancyStDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancySt', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByVacancyUr() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyUr', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> sortByVacancyUrDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyUr', Sort.desc);
    });
  }
}

extension JobEntityQuerySortThenBy
    on QueryBuilder<JobEntity, JobEntity, QSortThenBy> {
  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByAdmitCardDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'admitCardDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByAdmitCardDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'admitCardDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByApplicationLastDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationLastDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      thenByApplicationLastDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationLastDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      thenByApplicationStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationStartDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      thenByApplicationStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationStartDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByApplicationUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationUrl', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByApplicationUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'applicationUrl', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByCompetitionIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'competitionIndex', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      thenByCompetitionIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'competitionIndex', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByDataConfidenceScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataConfidenceScore', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      thenByDataConfidenceScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dataConfidenceScore', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByExamDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'examDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByExamDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'examDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByIsVerified() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isVerified', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByIsVerifiedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isVerified', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByMaxAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxAge', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByMaxAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maxAge', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByMinAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minAge', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByMinAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'minAge', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByNotificationPdfUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificationPdfUrl', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      thenByNotificationPdfUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notificationPdfUrl', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByPayScale() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'payScale', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByPayScaleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'payScale', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByQualificationKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualificationKey', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      thenByQualificationKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'qualificationKey', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByRecruitmentStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recruitmentStatus', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      thenByRecruitmentStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recruitmentStatus', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      thenByRequiredQualification() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredQualification', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy>
      thenByRequiredQualificationDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'requiredQualification', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByResultDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resultDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByResultDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resultDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenBySectorKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorKey', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenBySectorKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorKey', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByShortTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shortTitle', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByShortTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shortTitle', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByStateScope() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stateScope', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByStateScopeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'stateScope', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByTotalVacancies() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalVacancies', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByTotalVacanciesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalVacancies', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByUpdatedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedDate', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByUpdatedDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedDate', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByVacancyEws() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyEws', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByVacancyEwsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyEws', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByVacancyObc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyObc', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByVacancyObcDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyObc', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByVacancySc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancySc', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByVacancyScDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancySc', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByVacancySt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancySt', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByVacancyStDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancySt', Sort.desc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByVacancyUr() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyUr', Sort.asc);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QAfterSortBy> thenByVacancyUrDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'vacancyUr', Sort.desc);
    });
  }
}

extension JobEntityQueryWhereDistinct
    on QueryBuilder<JobEntity, JobEntity, QDistinct> {
  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByAdmitCardDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'admitCardDate');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct>
      distinctByApplicationLastDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'applicationLastDate');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct>
      distinctByApplicationStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'applicationStartDate');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByApplicationUrl(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'applicationUrl',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByCompetitionIndex(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'competitionIndex',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct>
      distinctByDataConfidenceScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dataConfidenceScore');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByExamDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'examDate');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctById(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'id', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByIsVerified() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isVerified');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByMaxAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maxAge');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByMinAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'minAge');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByNotificationPdfUrl(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notificationPdfUrl',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByPayScale(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'payScale', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByQualificationKey(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'qualificationKey',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByRecruitmentStatus(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'recruitmentStatus',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByRequiredQualification(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'requiredQualification',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByResultDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'resultDate');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctBySectorKey(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sectorKey', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByShortTitle(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'shortTitle', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByStateScope(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'stateScope', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByTitle(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByTotalVacancies() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalVacancies');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByUpdatedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedDate');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByVacancyEws() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vacancyEws');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByVacancyObc() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vacancyObc');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByVacancySc() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vacancySc');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByVacancySt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vacancySt');
    });
  }

  QueryBuilder<JobEntity, JobEntity, QDistinct> distinctByVacancyUr() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'vacancyUr');
    });
  }
}

extension JobEntityQueryProperty
    on QueryBuilder<JobEntity, JobEntity, QQueryProperty> {
  QueryBuilder<JobEntity, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<JobEntity, DateTime?, QQueryOperations> admitCardDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'admitCardDate');
    });
  }

  QueryBuilder<JobEntity, DateTime?, QQueryOperations>
      applicationLastDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'applicationLastDate');
    });
  }

  QueryBuilder<JobEntity, DateTime?, QQueryOperations>
      applicationStartDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'applicationStartDate');
    });
  }

  QueryBuilder<JobEntity, String?, QQueryOperations> applicationUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'applicationUrl');
    });
  }

  QueryBuilder<JobEntity, String, QQueryOperations> competitionIndexProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'competitionIndex');
    });
  }

  QueryBuilder<JobEntity, int?, QQueryOperations>
      dataConfidenceScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dataConfidenceScore');
    });
  }

  QueryBuilder<JobEntity, List<JobEligibilityEntity>, QQueryOperations>
      eligibilityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'eligibility');
    });
  }

  QueryBuilder<JobEntity, DateTime?, QQueryOperations> examDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'examDate');
    });
  }

  QueryBuilder<JobEntity, String, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<JobEntity, bool, QQueryOperations> isVerifiedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isVerified');
    });
  }

  QueryBuilder<JobEntity, int?, QQueryOperations> maxAgeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maxAge');
    });
  }

  QueryBuilder<JobEntity, int?, QQueryOperations> minAgeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'minAge');
    });
  }

  QueryBuilder<JobEntity, String?, QQueryOperations>
      notificationPdfUrlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notificationPdfUrl');
    });
  }

  QueryBuilder<JobEntity, String?, QQueryOperations> payScaleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'payScale');
    });
  }

  QueryBuilder<JobEntity, String?, QQueryOperations>
      qualificationKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'qualificationKey');
    });
  }

  QueryBuilder<JobEntity, RecruitingBodyModel?, QQueryOperations>
      recruitingBodyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'recruitingBody');
    });
  }

  QueryBuilder<JobEntity, String, QQueryOperations>
      recruitmentStatusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'recruitmentStatus');
    });
  }

  QueryBuilder<JobEntity, String?, QQueryOperations>
      requiredQualificationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'requiredQualification');
    });
  }

  QueryBuilder<JobEntity, DateTime?, QQueryOperations> resultDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'resultDate');
    });
  }

  QueryBuilder<JobEntity, String?, QQueryOperations> sectorKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sectorKey');
    });
  }

  QueryBuilder<JobEntity, String?, QQueryOperations> shortTitleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'shortTitle');
    });
  }

  QueryBuilder<JobEntity, String?, QQueryOperations> stateScopeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'stateScope');
    });
  }

  QueryBuilder<JobEntity, List<TaxonomyModel>, QQueryOperations>
      taxonomiesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'taxonomies');
    });
  }

  QueryBuilder<JobEntity, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<JobEntity, int?, QQueryOperations> totalVacanciesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalVacancies');
    });
  }

  QueryBuilder<JobEntity, DateTime, QQueryOperations> updatedDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedDate');
    });
  }

  QueryBuilder<JobEntity, List<JobVacancyEntity>, QQueryOperations>
      vacanciesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vacancies');
    });
  }

  QueryBuilder<JobEntity, int?, QQueryOperations> vacancyEwsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vacancyEws');
    });
  }

  QueryBuilder<JobEntity, int?, QQueryOperations> vacancyObcProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vacancyObc');
    });
  }

  QueryBuilder<JobEntity, int?, QQueryOperations> vacancyScProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vacancySc');
    });
  }

  QueryBuilder<JobEntity, int?, QQueryOperations> vacancyStProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vacancySt');
    });
  }

  QueryBuilder<JobEntity, int?, QQueryOperations> vacancyUrProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'vacancyUr');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const JobEligibilityEntitySchema = Schema(
  name: r'JobEligibilityEntity',
  id: -3172134940924305457,
  properties: {
    r'experienceYearsRequired': PropertySchema(
      id: 0,
      name: r'experienceYearsRequired',
      type: IsarType.long,
    ),
    r'maximumAgeLimit': PropertySchema(
      id: 1,
      name: r'maximumAgeLimit',
      type: IsarType.long,
    ),
    r'minimumAgeLimit': PropertySchema(
      id: 2,
      name: r'minimumAgeLimit',
      type: IsarType.long,
    ),
    r'requiredDegreeType': PropertySchema(
      id: 3,
      name: r'requiredDegreeType',
      type: IsarType.string,
    )
  },
  estimateSize: _jobEligibilityEntityEstimateSize,
  serialize: _jobEligibilityEntitySerialize,
  deserialize: _jobEligibilityEntityDeserialize,
  deserializeProp: _jobEligibilityEntityDeserializeProp,
);

int _jobEligibilityEntityEstimateSize(
  JobEligibilityEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.requiredDegreeType;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _jobEligibilityEntitySerialize(
  JobEligibilityEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.experienceYearsRequired);
  writer.writeLong(offsets[1], object.maximumAgeLimit);
  writer.writeLong(offsets[2], object.minimumAgeLimit);
  writer.writeString(offsets[3], object.requiredDegreeType);
}

JobEligibilityEntity _jobEligibilityEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = JobEligibilityEntity(
    experienceYearsRequired: reader.readLongOrNull(offsets[0]),
    maximumAgeLimit: reader.readLongOrNull(offsets[1]),
    minimumAgeLimit: reader.readLongOrNull(offsets[2]),
    requiredDegreeType: reader.readStringOrNull(offsets[3]),
  );
  return object;
}

P _jobEligibilityEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readLongOrNull(offset)) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension JobEligibilityEntityQueryFilter on QueryBuilder<JobEligibilityEntity,
    JobEligibilityEntity, QFilterCondition> {
  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> experienceYearsRequiredIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'experienceYearsRequired',
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> experienceYearsRequiredIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'experienceYearsRequired',
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> experienceYearsRequiredEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'experienceYearsRequired',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> experienceYearsRequiredGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'experienceYearsRequired',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> experienceYearsRequiredLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'experienceYearsRequired',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> experienceYearsRequiredBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'experienceYearsRequired',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> maximumAgeLimitIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'maximumAgeLimit',
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> maximumAgeLimitIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'maximumAgeLimit',
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> maximumAgeLimitEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maximumAgeLimit',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> maximumAgeLimitGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'maximumAgeLimit',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> maximumAgeLimitLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'maximumAgeLimit',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> maximumAgeLimitBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'maximumAgeLimit',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> minimumAgeLimitIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'minimumAgeLimit',
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> minimumAgeLimitIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'minimumAgeLimit',
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> minimumAgeLimitEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'minimumAgeLimit',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> minimumAgeLimitGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'minimumAgeLimit',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> minimumAgeLimitLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'minimumAgeLimit',
        value: value,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> minimumAgeLimitBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'minimumAgeLimit',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> requiredDegreeTypeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'requiredDegreeType',
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> requiredDegreeTypeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'requiredDegreeType',
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> requiredDegreeTypeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requiredDegreeType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> requiredDegreeTypeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'requiredDegreeType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> requiredDegreeTypeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'requiredDegreeType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> requiredDegreeTypeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'requiredDegreeType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> requiredDegreeTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'requiredDegreeType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> requiredDegreeTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'requiredDegreeType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
          QAfterFilterCondition>
      requiredDegreeTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'requiredDegreeType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
          QAfterFilterCondition>
      requiredDegreeTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'requiredDegreeType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> requiredDegreeTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'requiredDegreeType',
        value: '',
      ));
    });
  }

  QueryBuilder<JobEligibilityEntity, JobEligibilityEntity,
      QAfterFilterCondition> requiredDegreeTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'requiredDegreeType',
        value: '',
      ));
    });
  }
}

extension JobEligibilityEntityQueryObject on QueryBuilder<JobEligibilityEntity,
    JobEligibilityEntity, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const JobVacancyEntitySchema = Schema(
  name: r'JobVacancyEntity',
  id: -6168468806496878648,
  properties: {
    r'totalAggregate': PropertySchema(
      id: 0,
      name: r'totalAggregate',
      type: IsarType.long,
    ),
    r'unreservedUr': PropertySchema(
      id: 1,
      name: r'unreservedUr',
      type: IsarType.long,
    )
  },
  estimateSize: _jobVacancyEntityEstimateSize,
  serialize: _jobVacancyEntitySerialize,
  deserialize: _jobVacancyEntityDeserialize,
  deserializeProp: _jobVacancyEntityDeserializeProp,
);

int _jobVacancyEntityEstimateSize(
  JobVacancyEntity object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _jobVacancyEntitySerialize(
  JobVacancyEntity object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.totalAggregate);
  writer.writeLong(offsets[1], object.unreservedUr);
}

JobVacancyEntity _jobVacancyEntityDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = JobVacancyEntity(
    totalAggregate: reader.readLongOrNull(offsets[0]),
    unreservedUr: reader.readLongOrNull(offsets[1]),
  );
  return object;
}

P _jobVacancyEntityDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readLongOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension JobVacancyEntityQueryFilter
    on QueryBuilder<JobVacancyEntity, JobVacancyEntity, QFilterCondition> {
  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      totalAggregateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'totalAggregate',
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      totalAggregateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'totalAggregate',
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      totalAggregateEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalAggregate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      totalAggregateGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalAggregate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      totalAggregateLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalAggregate',
        value: value,
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      totalAggregateBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalAggregate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      unreservedUrIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'unreservedUr',
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      unreservedUrIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'unreservedUr',
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      unreservedUrEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'unreservedUr',
        value: value,
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      unreservedUrGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'unreservedUr',
        value: value,
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      unreservedUrLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'unreservedUr',
        value: value,
      ));
    });
  }

  QueryBuilder<JobVacancyEntity, JobVacancyEntity, QAfterFilterCondition>
      unreservedUrBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'unreservedUr',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension JobVacancyEntityQueryObject
    on QueryBuilder<JobVacancyEntity, JobVacancyEntity, QFilterCondition> {}
