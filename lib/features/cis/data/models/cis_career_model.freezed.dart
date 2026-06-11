// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cis_career_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CisCareerModel _$CisCareerModelFromJson(Map<String, dynamic> json) {
  return _CisCareerModel.fromJson(json);
}

/// @nodoc
mixin _$CisCareerModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'career_name')
  String get careerName => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'difficulty_score')
  int get difficultyScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'competition_score')
  int get competitionScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'demand_score')
  int get demandScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'stability_score')
  int get stabilityScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'ai_impact_score')
  int get aiImpactScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'ground_reality')
  String? get groundReality => throw _privateConstructorUsedError;
  String? get misconceptions => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CisCareerModelCopyWith<CisCareerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CisCareerModelCopyWith<$Res> {
  factory $CisCareerModelCopyWith(
          CisCareerModel value, $Res Function(CisCareerModel) then) =
      _$CisCareerModelCopyWithImpl<$Res, CisCareerModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'career_name') String careerName,
      String category,
      @JsonKey(name: 'difficulty_score') int difficultyScore,
      @JsonKey(name: 'competition_score') int competitionScore,
      @JsonKey(name: 'demand_score') int demandScore,
      @JsonKey(name: 'stability_score') int stabilityScore,
      @JsonKey(name: 'ai_impact_score') int aiImpactScore,
      @JsonKey(name: 'ground_reality') String? groundReality,
      String? misconceptions,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$CisCareerModelCopyWithImpl<$Res, $Val extends CisCareerModel>
    implements $CisCareerModelCopyWith<$Res> {
  _$CisCareerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? careerName = null,
    Object? category = null,
    Object? difficultyScore = null,
    Object? competitionScore = null,
    Object? demandScore = null,
    Object? stabilityScore = null,
    Object? aiImpactScore = null,
    Object? groundReality = freezed,
    Object? misconceptions = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      careerName: null == careerName
          ? _value.careerName
          : careerName // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      difficultyScore: null == difficultyScore
          ? _value.difficultyScore
          : difficultyScore // ignore: cast_nullable_to_non_nullable
              as int,
      competitionScore: null == competitionScore
          ? _value.competitionScore
          : competitionScore // ignore: cast_nullable_to_non_nullable
              as int,
      demandScore: null == demandScore
          ? _value.demandScore
          : demandScore // ignore: cast_nullable_to_non_nullable
              as int,
      stabilityScore: null == stabilityScore
          ? _value.stabilityScore
          : stabilityScore // ignore: cast_nullable_to_non_nullable
              as int,
      aiImpactScore: null == aiImpactScore
          ? _value.aiImpactScore
          : aiImpactScore // ignore: cast_nullable_to_non_nullable
              as int,
      groundReality: freezed == groundReality
          ? _value.groundReality
          : groundReality // ignore: cast_nullable_to_non_nullable
              as String?,
      misconceptions: freezed == misconceptions
          ? _value.misconceptions
          : misconceptions // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CisCareerModelImplCopyWith<$Res>
    implements $CisCareerModelCopyWith<$Res> {
  factory _$$CisCareerModelImplCopyWith(_$CisCareerModelImpl value,
          $Res Function(_$CisCareerModelImpl) then) =
      __$$CisCareerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'career_name') String careerName,
      String category,
      @JsonKey(name: 'difficulty_score') int difficultyScore,
      @JsonKey(name: 'competition_score') int competitionScore,
      @JsonKey(name: 'demand_score') int demandScore,
      @JsonKey(name: 'stability_score') int stabilityScore,
      @JsonKey(name: 'ai_impact_score') int aiImpactScore,
      @JsonKey(name: 'ground_reality') String? groundReality,
      String? misconceptions,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$CisCareerModelImplCopyWithImpl<$Res>
    extends _$CisCareerModelCopyWithImpl<$Res, _$CisCareerModelImpl>
    implements _$$CisCareerModelImplCopyWith<$Res> {
  __$$CisCareerModelImplCopyWithImpl(
      _$CisCareerModelImpl _value, $Res Function(_$CisCareerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? careerName = null,
    Object? category = null,
    Object? difficultyScore = null,
    Object? competitionScore = null,
    Object? demandScore = null,
    Object? stabilityScore = null,
    Object? aiImpactScore = null,
    Object? groundReality = freezed,
    Object? misconceptions = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$CisCareerModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      careerName: null == careerName
          ? _value.careerName
          : careerName // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      difficultyScore: null == difficultyScore
          ? _value.difficultyScore
          : difficultyScore // ignore: cast_nullable_to_non_nullable
              as int,
      competitionScore: null == competitionScore
          ? _value.competitionScore
          : competitionScore // ignore: cast_nullable_to_non_nullable
              as int,
      demandScore: null == demandScore
          ? _value.demandScore
          : demandScore // ignore: cast_nullable_to_non_nullable
              as int,
      stabilityScore: null == stabilityScore
          ? _value.stabilityScore
          : stabilityScore // ignore: cast_nullable_to_non_nullable
              as int,
      aiImpactScore: null == aiImpactScore
          ? _value.aiImpactScore
          : aiImpactScore // ignore: cast_nullable_to_non_nullable
              as int,
      groundReality: freezed == groundReality
          ? _value.groundReality
          : groundReality // ignore: cast_nullable_to_non_nullable
              as String?,
      misconceptions: freezed == misconceptions
          ? _value.misconceptions
          : misconceptions // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CisCareerModelImpl implements _CisCareerModel {
  const _$CisCareerModelImpl(
      {required this.id,
      @JsonKey(name: 'career_name') required this.careerName,
      required this.category,
      @JsonKey(name: 'difficulty_score') this.difficultyScore = 0,
      @JsonKey(name: 'competition_score') this.competitionScore = 0,
      @JsonKey(name: 'demand_score') this.demandScore = 0,
      @JsonKey(name: 'stability_score') this.stabilityScore = 0,
      @JsonKey(name: 'ai_impact_score') this.aiImpactScore = 0,
      @JsonKey(name: 'ground_reality') this.groundReality,
      this.misconceptions,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$CisCareerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CisCareerModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'career_name')
  final String careerName;
  @override
  final String category;
  @override
  @JsonKey(name: 'difficulty_score')
  final int difficultyScore;
  @override
  @JsonKey(name: 'competition_score')
  final int competitionScore;
  @override
  @JsonKey(name: 'demand_score')
  final int demandScore;
  @override
  @JsonKey(name: 'stability_score')
  final int stabilityScore;
  @override
  @JsonKey(name: 'ai_impact_score')
  final int aiImpactScore;
  @override
  @JsonKey(name: 'ground_reality')
  final String? groundReality;
  @override
  final String? misconceptions;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CisCareerModel(id: $id, careerName: $careerName, category: $category, difficultyScore: $difficultyScore, competitionScore: $competitionScore, demandScore: $demandScore, stabilityScore: $stabilityScore, aiImpactScore: $aiImpactScore, groundReality: $groundReality, misconceptions: $misconceptions, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CisCareerModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.careerName, careerName) ||
                other.careerName == careerName) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.difficultyScore, difficultyScore) ||
                other.difficultyScore == difficultyScore) &&
            (identical(other.competitionScore, competitionScore) ||
                other.competitionScore == competitionScore) &&
            (identical(other.demandScore, demandScore) ||
                other.demandScore == demandScore) &&
            (identical(other.stabilityScore, stabilityScore) ||
                other.stabilityScore == stabilityScore) &&
            (identical(other.aiImpactScore, aiImpactScore) ||
                other.aiImpactScore == aiImpactScore) &&
            (identical(other.groundReality, groundReality) ||
                other.groundReality == groundReality) &&
            (identical(other.misconceptions, misconceptions) ||
                other.misconceptions == misconceptions) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      careerName,
      category,
      difficultyScore,
      competitionScore,
      demandScore,
      stabilityScore,
      aiImpactScore,
      groundReality,
      misconceptions,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CisCareerModelImplCopyWith<_$CisCareerModelImpl> get copyWith =>
      __$$CisCareerModelImplCopyWithImpl<_$CisCareerModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CisCareerModelImplToJson(
      this,
    );
  }
}

abstract class _CisCareerModel implements CisCareerModel {
  const factory _CisCareerModel(
          {required final String id,
          @JsonKey(name: 'career_name') required final String careerName,
          required final String category,
          @JsonKey(name: 'difficulty_score') final int difficultyScore,
          @JsonKey(name: 'competition_score') final int competitionScore,
          @JsonKey(name: 'demand_score') final int demandScore,
          @JsonKey(name: 'stability_score') final int stabilityScore,
          @JsonKey(name: 'ai_impact_score') final int aiImpactScore,
          @JsonKey(name: 'ground_reality') final String? groundReality,
          final String? misconceptions,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$CisCareerModelImpl;

  factory _CisCareerModel.fromJson(Map<String, dynamic> json) =
      _$CisCareerModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'career_name')
  String get careerName;
  @override
  String get category;
  @override
  @JsonKey(name: 'difficulty_score')
  int get difficultyScore;
  @override
  @JsonKey(name: 'competition_score')
  int get competitionScore;
  @override
  @JsonKey(name: 'demand_score')
  int get demandScore;
  @override
  @JsonKey(name: 'stability_score')
  int get stabilityScore;
  @override
  @JsonKey(name: 'ai_impact_score')
  int get aiImpactScore;
  @override
  @JsonKey(name: 'ground_reality')
  String? get groundReality;
  @override
  String? get misconceptions;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$CisCareerModelImplCopyWith<_$CisCareerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
