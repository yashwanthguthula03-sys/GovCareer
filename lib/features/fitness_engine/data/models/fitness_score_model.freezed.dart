// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fitness_score_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FitnessScore _$FitnessScoreFromJson(Map<String, dynamic> json) {
  return _FitnessScore.fromJson(json);
}

/// @nodoc
mixin _$FitnessScore {
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'base_fitness')
  int get baseFitness => throw _privateConstructorUsedError;
  @JsonKey(name: 'momentum_multiplier')
  double get momentumMultiplier => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_calculated')
  DateTime? get lastCalculated => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FitnessScoreCopyWith<FitnessScore> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FitnessScoreCopyWith<$Res> {
  factory $FitnessScoreCopyWith(
          FitnessScore value, $Res Function(FitnessScore) then) =
      _$FitnessScoreCopyWithImpl<$Res, FitnessScore>;
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'base_fitness') int baseFitness,
      @JsonKey(name: 'momentum_multiplier') double momentumMultiplier,
      @JsonKey(name: 'last_calculated') DateTime? lastCalculated});
}

/// @nodoc
class _$FitnessScoreCopyWithImpl<$Res, $Val extends FitnessScore>
    implements $FitnessScoreCopyWith<$Res> {
  _$FitnessScoreCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? baseFitness = null,
    Object? momentumMultiplier = null,
    Object? lastCalculated = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      baseFitness: null == baseFitness
          ? _value.baseFitness
          : baseFitness // ignore: cast_nullable_to_non_nullable
              as int,
      momentumMultiplier: null == momentumMultiplier
          ? _value.momentumMultiplier
          : momentumMultiplier // ignore: cast_nullable_to_non_nullable
              as double,
      lastCalculated: freezed == lastCalculated
          ? _value.lastCalculated
          : lastCalculated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FitnessScoreImplCopyWith<$Res>
    implements $FitnessScoreCopyWith<$Res> {
  factory _$$FitnessScoreImplCopyWith(
          _$FitnessScoreImpl value, $Res Function(_$FitnessScoreImpl) then) =
      __$$FitnessScoreImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'base_fitness') int baseFitness,
      @JsonKey(name: 'momentum_multiplier') double momentumMultiplier,
      @JsonKey(name: 'last_calculated') DateTime? lastCalculated});
}

/// @nodoc
class __$$FitnessScoreImplCopyWithImpl<$Res>
    extends _$FitnessScoreCopyWithImpl<$Res, _$FitnessScoreImpl>
    implements _$$FitnessScoreImplCopyWith<$Res> {
  __$$FitnessScoreImplCopyWithImpl(
      _$FitnessScoreImpl _value, $Res Function(_$FitnessScoreImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? baseFitness = null,
    Object? momentumMultiplier = null,
    Object? lastCalculated = freezed,
  }) {
    return _then(_$FitnessScoreImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      baseFitness: null == baseFitness
          ? _value.baseFitness
          : baseFitness // ignore: cast_nullable_to_non_nullable
              as int,
      momentumMultiplier: null == momentumMultiplier
          ? _value.momentumMultiplier
          : momentumMultiplier // ignore: cast_nullable_to_non_nullable
              as double,
      lastCalculated: freezed == lastCalculated
          ? _value.lastCalculated
          : lastCalculated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FitnessScoreImpl extends _FitnessScore {
  const _$FitnessScoreImpl(
      {@JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'base_fitness') this.baseFitness = 10,
      @JsonKey(name: 'momentum_multiplier') this.momentumMultiplier = 1.0,
      @JsonKey(name: 'last_calculated') this.lastCalculated})
      : super._();

  factory _$FitnessScoreImpl.fromJson(Map<String, dynamic> json) =>
      _$$FitnessScoreImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'base_fitness')
  final int baseFitness;
  @override
  @JsonKey(name: 'momentum_multiplier')
  final double momentumMultiplier;
  @override
  @JsonKey(name: 'last_calculated')
  final DateTime? lastCalculated;

  @override
  String toString() {
    return 'FitnessScore(userId: $userId, baseFitness: $baseFitness, momentumMultiplier: $momentumMultiplier, lastCalculated: $lastCalculated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FitnessScoreImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.baseFitness, baseFitness) ||
                other.baseFitness == baseFitness) &&
            (identical(other.momentumMultiplier, momentumMultiplier) ||
                other.momentumMultiplier == momentumMultiplier) &&
            (identical(other.lastCalculated, lastCalculated) ||
                other.lastCalculated == lastCalculated));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, userId, baseFitness, momentumMultiplier, lastCalculated);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FitnessScoreImplCopyWith<_$FitnessScoreImpl> get copyWith =>
      __$$FitnessScoreImplCopyWithImpl<_$FitnessScoreImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FitnessScoreImplToJson(
      this,
    );
  }
}

abstract class _FitnessScore extends FitnessScore {
  const factory _FitnessScore(
          {@JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'base_fitness') final int baseFitness,
          @JsonKey(name: 'momentum_multiplier') final double momentumMultiplier,
          @JsonKey(name: 'last_calculated') final DateTime? lastCalculated}) =
      _$FitnessScoreImpl;
  const _FitnessScore._() : super._();

  factory _FitnessScore.fromJson(Map<String, dynamic> json) =
      _$FitnessScoreImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'base_fitness')
  int get baseFitness;
  @override
  @JsonKey(name: 'momentum_multiplier')
  double get momentumMultiplier;
  @override
  @JsonKey(name: 'last_calculated')
  DateTime? get lastCalculated;
  @override
  @JsonKey(ignore: true)
  _$$FitnessScoreImplCopyWith<_$FitnessScoreImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
