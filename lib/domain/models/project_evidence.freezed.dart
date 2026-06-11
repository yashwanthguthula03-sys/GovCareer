// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_evidence.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProjectEvidence _$ProjectEvidenceFromJson(Map<String, dynamic> json) {
  return _ProjectEvidence.fromJson(json);
}

/// @nodoc
mixin _$ProjectEvidence {
  String get id => throw _privateConstructorUsedError;
  String get projectName => throw _privateConstructorUsedError;
  List<String> get skillsUtilized => throw _privateConstructorUsedError;
  int get impactScore => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProjectEvidenceCopyWith<ProjectEvidence> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProjectEvidenceCopyWith<$Res> {
  factory $ProjectEvidenceCopyWith(
          ProjectEvidence value, $Res Function(ProjectEvidence) then) =
      _$ProjectEvidenceCopyWithImpl<$Res, ProjectEvidence>;
  @useResult
  $Res call(
      {String id,
      String projectName,
      List<String> skillsUtilized,
      int impactScore});
}

/// @nodoc
class _$ProjectEvidenceCopyWithImpl<$Res, $Val extends ProjectEvidence>
    implements $ProjectEvidenceCopyWith<$Res> {
  _$ProjectEvidenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectName = null,
    Object? skillsUtilized = null,
    Object? impactScore = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      projectName: null == projectName
          ? _value.projectName
          : projectName // ignore: cast_nullable_to_non_nullable
              as String,
      skillsUtilized: null == skillsUtilized
          ? _value.skillsUtilized
          : skillsUtilized // ignore: cast_nullable_to_non_nullable
              as List<String>,
      impactScore: null == impactScore
          ? _value.impactScore
          : impactScore // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProjectEvidenceImplCopyWith<$Res>
    implements $ProjectEvidenceCopyWith<$Res> {
  factory _$$ProjectEvidenceImplCopyWith(_$ProjectEvidenceImpl value,
          $Res Function(_$ProjectEvidenceImpl) then) =
      __$$ProjectEvidenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String projectName,
      List<String> skillsUtilized,
      int impactScore});
}

/// @nodoc
class __$$ProjectEvidenceImplCopyWithImpl<$Res>
    extends _$ProjectEvidenceCopyWithImpl<$Res, _$ProjectEvidenceImpl>
    implements _$$ProjectEvidenceImplCopyWith<$Res> {
  __$$ProjectEvidenceImplCopyWithImpl(
      _$ProjectEvidenceImpl _value, $Res Function(_$ProjectEvidenceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? projectName = null,
    Object? skillsUtilized = null,
    Object? impactScore = null,
  }) {
    return _then(_$ProjectEvidenceImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      projectName: null == projectName
          ? _value.projectName
          : projectName // ignore: cast_nullable_to_non_nullable
              as String,
      skillsUtilized: null == skillsUtilized
          ? _value._skillsUtilized
          : skillsUtilized // ignore: cast_nullable_to_non_nullable
              as List<String>,
      impactScore: null == impactScore
          ? _value.impactScore
          : impactScore // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProjectEvidenceImpl implements _ProjectEvidence {
  const _$ProjectEvidenceImpl(
      {required this.id,
      required this.projectName,
      required final List<String> skillsUtilized,
      required this.impactScore})
      : _skillsUtilized = skillsUtilized;

  factory _$ProjectEvidenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProjectEvidenceImplFromJson(json);

  @override
  final String id;
  @override
  final String projectName;
  final List<String> _skillsUtilized;
  @override
  List<String> get skillsUtilized {
    if (_skillsUtilized is EqualUnmodifiableListView) return _skillsUtilized;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_skillsUtilized);
  }

  @override
  final int impactScore;

  @override
  String toString() {
    return 'ProjectEvidence(id: $id, projectName: $projectName, skillsUtilized: $skillsUtilized, impactScore: $impactScore)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProjectEvidenceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            const DeepCollectionEquality()
                .equals(other._skillsUtilized, _skillsUtilized) &&
            (identical(other.impactScore, impactScore) ||
                other.impactScore == impactScore));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, projectName,
      const DeepCollectionEquality().hash(_skillsUtilized), impactScore);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProjectEvidenceImplCopyWith<_$ProjectEvidenceImpl> get copyWith =>
      __$$ProjectEvidenceImplCopyWithImpl<_$ProjectEvidenceImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProjectEvidenceImplToJson(
      this,
    );
  }
}

abstract class _ProjectEvidence implements ProjectEvidence {
  const factory _ProjectEvidence(
      {required final String id,
      required final String projectName,
      required final List<String> skillsUtilized,
      required final int impactScore}) = _$ProjectEvidenceImpl;

  factory _ProjectEvidence.fromJson(Map<String, dynamic> json) =
      _$ProjectEvidenceImpl.fromJson;

  @override
  String get id;
  @override
  String get projectName;
  @override
  List<String> get skillsUtilized;
  @override
  int get impactScore;
  @override
  @JsonKey(ignore: true)
  _$$ProjectEvidenceImplCopyWith<_$ProjectEvidenceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
