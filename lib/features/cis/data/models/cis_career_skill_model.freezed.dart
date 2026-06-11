// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cis_career_skill_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CisCareerSkillModel _$CisCareerSkillModelFromJson(Map<String, dynamic> json) {
  return _CisCareerSkillModel.fromJson(json);
}

/// @nodoc
mixin _$CisCareerSkillModel {
  @JsonKey(name: 'career_id')
  String get careerId => throw _privateConstructorUsedError;
  @JsonKey(name: 'skill_id')
  String get skillId => throw _privateConstructorUsedError;
  @JsonKey(name: 'importance_weight')
  int get importanceWeight => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CisCareerSkillModelCopyWith<CisCareerSkillModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CisCareerSkillModelCopyWith<$Res> {
  factory $CisCareerSkillModelCopyWith(
          CisCareerSkillModel value, $Res Function(CisCareerSkillModel) then) =
      _$CisCareerSkillModelCopyWithImpl<$Res, CisCareerSkillModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'career_id') String careerId,
      @JsonKey(name: 'skill_id') String skillId,
      @JsonKey(name: 'importance_weight') int importanceWeight,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class _$CisCareerSkillModelCopyWithImpl<$Res, $Val extends CisCareerSkillModel>
    implements $CisCareerSkillModelCopyWith<$Res> {
  _$CisCareerSkillModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? careerId = null,
    Object? skillId = null,
    Object? importanceWeight = null,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      careerId: null == careerId
          ? _value.careerId
          : careerId // ignore: cast_nullable_to_non_nullable
              as String,
      skillId: null == skillId
          ? _value.skillId
          : skillId // ignore: cast_nullable_to_non_nullable
              as String,
      importanceWeight: null == importanceWeight
          ? _value.importanceWeight
          : importanceWeight // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CisCareerSkillModelImplCopyWith<$Res>
    implements $CisCareerSkillModelCopyWith<$Res> {
  factory _$$CisCareerSkillModelImplCopyWith(_$CisCareerSkillModelImpl value,
          $Res Function(_$CisCareerSkillModelImpl) then) =
      __$$CisCareerSkillModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'career_id') String careerId,
      @JsonKey(name: 'skill_id') String skillId,
      @JsonKey(name: 'importance_weight') int importanceWeight,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class __$$CisCareerSkillModelImplCopyWithImpl<$Res>
    extends _$CisCareerSkillModelCopyWithImpl<$Res, _$CisCareerSkillModelImpl>
    implements _$$CisCareerSkillModelImplCopyWith<$Res> {
  __$$CisCareerSkillModelImplCopyWithImpl(_$CisCareerSkillModelImpl _value,
      $Res Function(_$CisCareerSkillModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? careerId = null,
    Object? skillId = null,
    Object? importanceWeight = null,
    Object? createdAt = freezed,
  }) {
    return _then(_$CisCareerSkillModelImpl(
      careerId: null == careerId
          ? _value.careerId
          : careerId // ignore: cast_nullable_to_non_nullable
              as String,
      skillId: null == skillId
          ? _value.skillId
          : skillId // ignore: cast_nullable_to_non_nullable
              as String,
      importanceWeight: null == importanceWeight
          ? _value.importanceWeight
          : importanceWeight // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CisCareerSkillModelImpl implements _CisCareerSkillModel {
  const _$CisCareerSkillModelImpl(
      {@JsonKey(name: 'career_id') required this.careerId,
      @JsonKey(name: 'skill_id') required this.skillId,
      @JsonKey(name: 'importance_weight') this.importanceWeight = 5,
      @JsonKey(name: 'created_at') this.createdAt});

  factory _$CisCareerSkillModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CisCareerSkillModelImplFromJson(json);

  @override
  @JsonKey(name: 'career_id')
  final String careerId;
  @override
  @JsonKey(name: 'skill_id')
  final String skillId;
  @override
  @JsonKey(name: 'importance_weight')
  final int importanceWeight;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'CisCareerSkillModel(careerId: $careerId, skillId: $skillId, importanceWeight: $importanceWeight, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CisCareerSkillModelImpl &&
            (identical(other.careerId, careerId) ||
                other.careerId == careerId) &&
            (identical(other.skillId, skillId) || other.skillId == skillId) &&
            (identical(other.importanceWeight, importanceWeight) ||
                other.importanceWeight == importanceWeight) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, careerId, skillId, importanceWeight, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CisCareerSkillModelImplCopyWith<_$CisCareerSkillModelImpl> get copyWith =>
      __$$CisCareerSkillModelImplCopyWithImpl<_$CisCareerSkillModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CisCareerSkillModelImplToJson(
      this,
    );
  }
}

abstract class _CisCareerSkillModel implements CisCareerSkillModel {
  const factory _CisCareerSkillModel(
          {@JsonKey(name: 'career_id') required final String careerId,
          @JsonKey(name: 'skill_id') required final String skillId,
          @JsonKey(name: 'importance_weight') final int importanceWeight,
          @JsonKey(name: 'created_at') final DateTime? createdAt}) =
      _$CisCareerSkillModelImpl;

  factory _CisCareerSkillModel.fromJson(Map<String, dynamic> json) =
      _$CisCareerSkillModelImpl.fromJson;

  @override
  @JsonKey(name: 'career_id')
  String get careerId;
  @override
  @JsonKey(name: 'skill_id')
  String get skillId;
  @override
  @JsonKey(name: 'importance_weight')
  int get importanceWeight;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$CisCareerSkillModelImplCopyWith<_$CisCareerSkillModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
