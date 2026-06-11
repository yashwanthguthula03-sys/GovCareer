// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_skill_node.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserSkillNode _$UserSkillNodeFromJson(Map<String, dynamic> json) {
  return _UserSkillNode.fromJson(json);
}

/// @nodoc
mixin _$UserSkillNode {
  String get id => throw _privateConstructorUsedError;
  String get skillName => throw _privateConstructorUsedError;
  int get completionPercentage => throw _privateConstructorUsedError;
  ValidationSource get validationSource => throw _privateConstructorUsedError;
  ConfidenceLevel get confidenceLevel => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserSkillNodeCopyWith<UserSkillNode> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSkillNodeCopyWith<$Res> {
  factory $UserSkillNodeCopyWith(
          UserSkillNode value, $Res Function(UserSkillNode) then) =
      _$UserSkillNodeCopyWithImpl<$Res, UserSkillNode>;
  @useResult
  $Res call(
      {String id,
      String skillName,
      int completionPercentage,
      ValidationSource validationSource,
      ConfidenceLevel confidenceLevel});
}

/// @nodoc
class _$UserSkillNodeCopyWithImpl<$Res, $Val extends UserSkillNode>
    implements $UserSkillNodeCopyWith<$Res> {
  _$UserSkillNodeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? skillName = null,
    Object? completionPercentage = null,
    Object? validationSource = null,
    Object? confidenceLevel = null,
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
      completionPercentage: null == completionPercentage
          ? _value.completionPercentage
          : completionPercentage // ignore: cast_nullable_to_non_nullable
              as int,
      validationSource: null == validationSource
          ? _value.validationSource
          : validationSource // ignore: cast_nullable_to_non_nullable
              as ValidationSource,
      confidenceLevel: null == confidenceLevel
          ? _value.confidenceLevel
          : confidenceLevel // ignore: cast_nullable_to_non_nullable
              as ConfidenceLevel,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserSkillNodeImplCopyWith<$Res>
    implements $UserSkillNodeCopyWith<$Res> {
  factory _$$UserSkillNodeImplCopyWith(
          _$UserSkillNodeImpl value, $Res Function(_$UserSkillNodeImpl) then) =
      __$$UserSkillNodeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String skillName,
      int completionPercentage,
      ValidationSource validationSource,
      ConfidenceLevel confidenceLevel});
}

/// @nodoc
class __$$UserSkillNodeImplCopyWithImpl<$Res>
    extends _$UserSkillNodeCopyWithImpl<$Res, _$UserSkillNodeImpl>
    implements _$$UserSkillNodeImplCopyWith<$Res> {
  __$$UserSkillNodeImplCopyWithImpl(
      _$UserSkillNodeImpl _value, $Res Function(_$UserSkillNodeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? skillName = null,
    Object? completionPercentage = null,
    Object? validationSource = null,
    Object? confidenceLevel = null,
  }) {
    return _then(_$UserSkillNodeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      skillName: null == skillName
          ? _value.skillName
          : skillName // ignore: cast_nullable_to_non_nullable
              as String,
      completionPercentage: null == completionPercentage
          ? _value.completionPercentage
          : completionPercentage // ignore: cast_nullable_to_non_nullable
              as int,
      validationSource: null == validationSource
          ? _value.validationSource
          : validationSource // ignore: cast_nullable_to_non_nullable
              as ValidationSource,
      confidenceLevel: null == confidenceLevel
          ? _value.confidenceLevel
          : confidenceLevel // ignore: cast_nullable_to_non_nullable
              as ConfidenceLevel,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSkillNodeImpl implements _UserSkillNode {
  const _$UserSkillNodeImpl(
      {required this.id,
      required this.skillName,
      required this.completionPercentage,
      required this.validationSource,
      required this.confidenceLevel});

  factory _$UserSkillNodeImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSkillNodeImplFromJson(json);

  @override
  final String id;
  @override
  final String skillName;
  @override
  final int completionPercentage;
  @override
  final ValidationSource validationSource;
  @override
  final ConfidenceLevel confidenceLevel;

  @override
  String toString() {
    return 'UserSkillNode(id: $id, skillName: $skillName, completionPercentage: $completionPercentage, validationSource: $validationSource, confidenceLevel: $confidenceLevel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSkillNodeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.skillName, skillName) ||
                other.skillName == skillName) &&
            (identical(other.completionPercentage, completionPercentage) ||
                other.completionPercentage == completionPercentage) &&
            (identical(other.validationSource, validationSource) ||
                other.validationSource == validationSource) &&
            (identical(other.confidenceLevel, confidenceLevel) ||
                other.confidenceLevel == confidenceLevel));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, skillName,
      completionPercentage, validationSource, confidenceLevel);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSkillNodeImplCopyWith<_$UserSkillNodeImpl> get copyWith =>
      __$$UserSkillNodeImplCopyWithImpl<_$UserSkillNodeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSkillNodeImplToJson(
      this,
    );
  }
}

abstract class _UserSkillNode implements UserSkillNode {
  const factory _UserSkillNode(
      {required final String id,
      required final String skillName,
      required final int completionPercentage,
      required final ValidationSource validationSource,
      required final ConfidenceLevel confidenceLevel}) = _$UserSkillNodeImpl;

  factory _UserSkillNode.fromJson(Map<String, dynamic> json) =
      _$UserSkillNodeImpl.fromJson;

  @override
  String get id;
  @override
  String get skillName;
  @override
  int get completionPercentage;
  @override
  ValidationSource get validationSource;
  @override
  ConfidenceLevel get confidenceLevel;
  @override
  @JsonKey(ignore: true)
  _$$UserSkillNodeImplCopyWith<_$UserSkillNodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
