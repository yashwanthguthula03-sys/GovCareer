// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'readiness_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReadinessProfile _$ReadinessProfileFromJson(Map<String, dynamic> json) {
  return _ReadinessProfile.fromJson(json);
}

/// @nodoc
mixin _$ReadinessProfile {
  int get technicalScore => throw _privateConstructorUsedError;
  int get projectScore => throw _privateConstructorUsedError;
  int get problemSolvingScore => throw _privateConstructorUsedError;
  int get deploymentScore => throw _privateConstructorUsedError;
  int get communicationScore => throw _privateConstructorUsedError;
  int get industryScore => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReadinessProfileCopyWith<ReadinessProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReadinessProfileCopyWith<$Res> {
  factory $ReadinessProfileCopyWith(
          ReadinessProfile value, $Res Function(ReadinessProfile) then) =
      _$ReadinessProfileCopyWithImpl<$Res, ReadinessProfile>;
  @useResult
  $Res call(
      {int technicalScore,
      int projectScore,
      int problemSolvingScore,
      int deploymentScore,
      int communicationScore,
      int industryScore});
}

/// @nodoc
class _$ReadinessProfileCopyWithImpl<$Res, $Val extends ReadinessProfile>
    implements $ReadinessProfileCopyWith<$Res> {
  _$ReadinessProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? technicalScore = null,
    Object? projectScore = null,
    Object? problemSolvingScore = null,
    Object? deploymentScore = null,
    Object? communicationScore = null,
    Object? industryScore = null,
  }) {
    return _then(_value.copyWith(
      technicalScore: null == technicalScore
          ? _value.technicalScore
          : technicalScore // ignore: cast_nullable_to_non_nullable
              as int,
      projectScore: null == projectScore
          ? _value.projectScore
          : projectScore // ignore: cast_nullable_to_non_nullable
              as int,
      problemSolvingScore: null == problemSolvingScore
          ? _value.problemSolvingScore
          : problemSolvingScore // ignore: cast_nullable_to_non_nullable
              as int,
      deploymentScore: null == deploymentScore
          ? _value.deploymentScore
          : deploymentScore // ignore: cast_nullable_to_non_nullable
              as int,
      communicationScore: null == communicationScore
          ? _value.communicationScore
          : communicationScore // ignore: cast_nullable_to_non_nullable
              as int,
      industryScore: null == industryScore
          ? _value.industryScore
          : industryScore // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReadinessProfileImplCopyWith<$Res>
    implements $ReadinessProfileCopyWith<$Res> {
  factory _$$ReadinessProfileImplCopyWith(_$ReadinessProfileImpl value,
          $Res Function(_$ReadinessProfileImpl) then) =
      __$$ReadinessProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int technicalScore,
      int projectScore,
      int problemSolvingScore,
      int deploymentScore,
      int communicationScore,
      int industryScore});
}

/// @nodoc
class __$$ReadinessProfileImplCopyWithImpl<$Res>
    extends _$ReadinessProfileCopyWithImpl<$Res, _$ReadinessProfileImpl>
    implements _$$ReadinessProfileImplCopyWith<$Res> {
  __$$ReadinessProfileImplCopyWithImpl(_$ReadinessProfileImpl _value,
      $Res Function(_$ReadinessProfileImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? technicalScore = null,
    Object? projectScore = null,
    Object? problemSolvingScore = null,
    Object? deploymentScore = null,
    Object? communicationScore = null,
    Object? industryScore = null,
  }) {
    return _then(_$ReadinessProfileImpl(
      technicalScore: null == technicalScore
          ? _value.technicalScore
          : technicalScore // ignore: cast_nullable_to_non_nullable
              as int,
      projectScore: null == projectScore
          ? _value.projectScore
          : projectScore // ignore: cast_nullable_to_non_nullable
              as int,
      problemSolvingScore: null == problemSolvingScore
          ? _value.problemSolvingScore
          : problemSolvingScore // ignore: cast_nullable_to_non_nullable
              as int,
      deploymentScore: null == deploymentScore
          ? _value.deploymentScore
          : deploymentScore // ignore: cast_nullable_to_non_nullable
              as int,
      communicationScore: null == communicationScore
          ? _value.communicationScore
          : communicationScore // ignore: cast_nullable_to_non_nullable
              as int,
      industryScore: null == industryScore
          ? _value.industryScore
          : industryScore // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReadinessProfileImpl extends _ReadinessProfile {
  const _$ReadinessProfileImpl(
      {required this.technicalScore,
      required this.projectScore,
      required this.problemSolvingScore,
      required this.deploymentScore,
      required this.communicationScore,
      required this.industryScore})
      : super._();

  factory _$ReadinessProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReadinessProfileImplFromJson(json);

  @override
  final int technicalScore;
  @override
  final int projectScore;
  @override
  final int problemSolvingScore;
  @override
  final int deploymentScore;
  @override
  final int communicationScore;
  @override
  final int industryScore;

  @override
  String toString() {
    return 'ReadinessProfile(technicalScore: $technicalScore, projectScore: $projectScore, problemSolvingScore: $problemSolvingScore, deploymentScore: $deploymentScore, communicationScore: $communicationScore, industryScore: $industryScore)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReadinessProfileImpl &&
            (identical(other.technicalScore, technicalScore) ||
                other.technicalScore == technicalScore) &&
            (identical(other.projectScore, projectScore) ||
                other.projectScore == projectScore) &&
            (identical(other.problemSolvingScore, problemSolvingScore) ||
                other.problemSolvingScore == problemSolvingScore) &&
            (identical(other.deploymentScore, deploymentScore) ||
                other.deploymentScore == deploymentScore) &&
            (identical(other.communicationScore, communicationScore) ||
                other.communicationScore == communicationScore) &&
            (identical(other.industryScore, industryScore) ||
                other.industryScore == industryScore));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, technicalScore, projectScore,
      problemSolvingScore, deploymentScore, communicationScore, industryScore);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReadinessProfileImplCopyWith<_$ReadinessProfileImpl> get copyWith =>
      __$$ReadinessProfileImplCopyWithImpl<_$ReadinessProfileImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReadinessProfileImplToJson(
      this,
    );
  }
}

abstract class _ReadinessProfile extends ReadinessProfile {
  const factory _ReadinessProfile(
      {required final int technicalScore,
      required final int projectScore,
      required final int problemSolvingScore,
      required final int deploymentScore,
      required final int communicationScore,
      required final int industryScore}) = _$ReadinessProfileImpl;
  const _ReadinessProfile._() : super._();

  factory _ReadinessProfile.fromJson(Map<String, dynamic> json) =
      _$ReadinessProfileImpl.fromJson;

  @override
  int get technicalScore;
  @override
  int get projectScore;
  @override
  int get problemSolvingScore;
  @override
  int get deploymentScore;
  @override
  int get communicationScore;
  @override
  int get industryScore;
  @override
  @JsonKey(ignore: true)
  _$$ReadinessProfileImplCopyWith<_$ReadinessProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
