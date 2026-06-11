// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'career_target.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CareerTarget _$CareerTargetFromJson(Map<String, dynamic> json) {
  return _CareerTarget.fromJson(json);
}

/// @nodoc
mixin _$CareerTarget {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  int get globalDemandScore => throw _privateConstructorUsedError;
  List<String> get requiredSkills => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CareerTargetCopyWith<CareerTarget> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CareerTargetCopyWith<$Res> {
  factory $CareerTargetCopyWith(
          CareerTarget value, $Res Function(CareerTarget) then) =
      _$CareerTargetCopyWithImpl<$Res, CareerTarget>;
  @useResult
  $Res call(
      {String id,
      String title,
      int globalDemandScore,
      List<String> requiredSkills});
}

/// @nodoc
class _$CareerTargetCopyWithImpl<$Res, $Val extends CareerTarget>
    implements $CareerTargetCopyWith<$Res> {
  _$CareerTargetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? globalDemandScore = null,
    Object? requiredSkills = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      globalDemandScore: null == globalDemandScore
          ? _value.globalDemandScore
          : globalDemandScore // ignore: cast_nullable_to_non_nullable
              as int,
      requiredSkills: null == requiredSkills
          ? _value.requiredSkills
          : requiredSkills // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CareerTargetImplCopyWith<$Res>
    implements $CareerTargetCopyWith<$Res> {
  factory _$$CareerTargetImplCopyWith(
          _$CareerTargetImpl value, $Res Function(_$CareerTargetImpl) then) =
      __$$CareerTargetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      int globalDemandScore,
      List<String> requiredSkills});
}

/// @nodoc
class __$$CareerTargetImplCopyWithImpl<$Res>
    extends _$CareerTargetCopyWithImpl<$Res, _$CareerTargetImpl>
    implements _$$CareerTargetImplCopyWith<$Res> {
  __$$CareerTargetImplCopyWithImpl(
      _$CareerTargetImpl _value, $Res Function(_$CareerTargetImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? globalDemandScore = null,
    Object? requiredSkills = null,
  }) {
    return _then(_$CareerTargetImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      globalDemandScore: null == globalDemandScore
          ? _value.globalDemandScore
          : globalDemandScore // ignore: cast_nullable_to_non_nullable
              as int,
      requiredSkills: null == requiredSkills
          ? _value._requiredSkills
          : requiredSkills // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CareerTargetImpl implements _CareerTarget {
  const _$CareerTargetImpl(
      {required this.id,
      required this.title,
      required this.globalDemandScore,
      required final List<String> requiredSkills})
      : _requiredSkills = requiredSkills;

  factory _$CareerTargetImpl.fromJson(Map<String, dynamic> json) =>
      _$$CareerTargetImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final int globalDemandScore;
  final List<String> _requiredSkills;
  @override
  List<String> get requiredSkills {
    if (_requiredSkills is EqualUnmodifiableListView) return _requiredSkills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_requiredSkills);
  }

  @override
  String toString() {
    return 'CareerTarget(id: $id, title: $title, globalDemandScore: $globalDemandScore, requiredSkills: $requiredSkills)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CareerTargetImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.globalDemandScore, globalDemandScore) ||
                other.globalDemandScore == globalDemandScore) &&
            const DeepCollectionEquality()
                .equals(other._requiredSkills, _requiredSkills));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, globalDemandScore,
      const DeepCollectionEquality().hash(_requiredSkills));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CareerTargetImplCopyWith<_$CareerTargetImpl> get copyWith =>
      __$$CareerTargetImplCopyWithImpl<_$CareerTargetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CareerTargetImplToJson(
      this,
    );
  }
}

abstract class _CareerTarget implements CareerTarget {
  const factory _CareerTarget(
      {required final String id,
      required final String title,
      required final int globalDemandScore,
      required final List<String> requiredSkills}) = _$CareerTargetImpl;

  factory _CareerTarget.fromJson(Map<String, dynamic> json) =
      _$CareerTargetImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  int get globalDemandScore;
  @override
  List<String> get requiredSkills;
  @override
  @JsonKey(ignore: true)
  _$$CareerTargetImplCopyWith<_$CareerTargetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
