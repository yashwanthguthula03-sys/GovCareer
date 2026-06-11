// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cis_skill_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CisSkillModel _$CisSkillModelFromJson(Map<String, dynamic> json) {
  return _CisSkillModel.fromJson(json);
}

/// @nodoc
mixin _$CisSkillModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'skill_name')
  String get skillName => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'market_value')
  int get marketValue => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CisSkillModelCopyWith<CisSkillModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CisSkillModelCopyWith<$Res> {
  factory $CisSkillModelCopyWith(
          CisSkillModel value, $Res Function(CisSkillModel) then) =
      _$CisSkillModelCopyWithImpl<$Res, CisSkillModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'skill_name') String skillName,
      String category,
      @JsonKey(name: 'market_value') int marketValue,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$CisSkillModelCopyWithImpl<$Res, $Val extends CisSkillModel>
    implements $CisSkillModelCopyWith<$Res> {
  _$CisSkillModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? skillName = null,
    Object? category = null,
    Object? marketValue = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      skillName: null == skillName
          ? _value.skillName
          : skillName // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      marketValue: null == marketValue
          ? _value.marketValue
          : marketValue // ignore: cast_nullable_to_non_nullable
              as int,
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
abstract class _$$CisSkillModelImplCopyWith<$Res>
    implements $CisSkillModelCopyWith<$Res> {
  factory _$$CisSkillModelImplCopyWith(
          _$CisSkillModelImpl value, $Res Function(_$CisSkillModelImpl) then) =
      __$$CisSkillModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'skill_name') String skillName,
      String category,
      @JsonKey(name: 'market_value') int marketValue,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$CisSkillModelImplCopyWithImpl<$Res>
    extends _$CisSkillModelCopyWithImpl<$Res, _$CisSkillModelImpl>
    implements _$$CisSkillModelImplCopyWith<$Res> {
  __$$CisSkillModelImplCopyWithImpl(
      _$CisSkillModelImpl _value, $Res Function(_$CisSkillModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? skillName = null,
    Object? category = null,
    Object? marketValue = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$CisSkillModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      skillName: null == skillName
          ? _value.skillName
          : skillName // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      marketValue: null == marketValue
          ? _value.marketValue
          : marketValue // ignore: cast_nullable_to_non_nullable
              as int,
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
class _$CisSkillModelImpl implements _CisSkillModel {
  const _$CisSkillModelImpl(
      {required this.id,
      @JsonKey(name: 'skill_name') required this.skillName,
      required this.category,
      @JsonKey(name: 'market_value') this.marketValue = 0,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$CisSkillModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CisSkillModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'skill_name')
  final String skillName;
  @override
  final String category;
  @override
  @JsonKey(name: 'market_value')
  final int marketValue;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CisSkillModel(id: $id, skillName: $skillName, category: $category, marketValue: $marketValue, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CisSkillModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.skillName, skillName) ||
                other.skillName == skillName) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.marketValue, marketValue) ||
                other.marketValue == marketValue) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, skillName, category, marketValue, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CisSkillModelImplCopyWith<_$CisSkillModelImpl> get copyWith =>
      __$$CisSkillModelImplCopyWithImpl<_$CisSkillModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CisSkillModelImplToJson(
      this,
    );
  }
}

abstract class _CisSkillModel implements CisSkillModel {
  const factory _CisSkillModel(
          {required final String id,
          @JsonKey(name: 'skill_name') required final String skillName,
          required final String category,
          @JsonKey(name: 'market_value') final int marketValue,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$CisSkillModelImpl;

  factory _CisSkillModel.fromJson(Map<String, dynamic> json) =
      _$CisSkillModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'skill_name')
  String get skillName;
  @override
  String get category;
  @override
  @JsonKey(name: 'market_value')
  int get marketValue;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$CisSkillModelImplCopyWith<_$CisSkillModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
