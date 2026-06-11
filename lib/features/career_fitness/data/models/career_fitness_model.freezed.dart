// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'career_fitness_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CareerFitnessModel _$CareerFitnessModelFromJson(Map<String, dynamic> json) {
  return _CareerFitnessModel.fromJson(json);
}

/// @nodoc
mixin _$CareerFitnessModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_score')
  int get totalScore => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_calculated_at')
  DateTime? get lastCalculatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CareerFitnessModelCopyWith<CareerFitnessModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CareerFitnessModelCopyWith<$Res> {
  factory $CareerFitnessModelCopyWith(
          CareerFitnessModel value, $Res Function(CareerFitnessModel) then) =
      _$CareerFitnessModelCopyWithImpl<$Res, CareerFitnessModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'total_score') int totalScore,
      @JsonKey(name: 'last_calculated_at') DateTime? lastCalculatedAt,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$CareerFitnessModelCopyWithImpl<$Res, $Val extends CareerFitnessModel>
    implements $CareerFitnessModelCopyWith<$Res> {
  _$CareerFitnessModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? totalScore = null,
    Object? lastCalculatedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      totalScore: null == totalScore
          ? _value.totalScore
          : totalScore // ignore: cast_nullable_to_non_nullable
              as int,
      lastCalculatedAt: freezed == lastCalculatedAt
          ? _value.lastCalculatedAt
          : lastCalculatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
abstract class _$$CareerFitnessModelImplCopyWith<$Res>
    implements $CareerFitnessModelCopyWith<$Res> {
  factory _$$CareerFitnessModelImplCopyWith(_$CareerFitnessModelImpl value,
          $Res Function(_$CareerFitnessModelImpl) then) =
      __$$CareerFitnessModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'total_score') int totalScore,
      @JsonKey(name: 'last_calculated_at') DateTime? lastCalculatedAt,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$CareerFitnessModelImplCopyWithImpl<$Res>
    extends _$CareerFitnessModelCopyWithImpl<$Res, _$CareerFitnessModelImpl>
    implements _$$CareerFitnessModelImplCopyWith<$Res> {
  __$$CareerFitnessModelImplCopyWithImpl(_$CareerFitnessModelImpl _value,
      $Res Function(_$CareerFitnessModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? totalScore = null,
    Object? lastCalculatedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$CareerFitnessModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      totalScore: null == totalScore
          ? _value.totalScore
          : totalScore // ignore: cast_nullable_to_non_nullable
              as int,
      lastCalculatedAt: freezed == lastCalculatedAt
          ? _value.lastCalculatedAt
          : lastCalculatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
class _$CareerFitnessModelImpl implements _CareerFitnessModel {
  const _$CareerFitnessModelImpl(
      {required this.id,
      @JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'total_score') this.totalScore = 0,
      @JsonKey(name: 'last_calculated_at') this.lastCalculatedAt,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$CareerFitnessModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CareerFitnessModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'total_score')
  final int totalScore;
  @override
  @JsonKey(name: 'last_calculated_at')
  final DateTime? lastCalculatedAt;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CareerFitnessModel(id: $id, userId: $userId, totalScore: $totalScore, lastCalculatedAt: $lastCalculatedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CareerFitnessModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.totalScore, totalScore) ||
                other.totalScore == totalScore) &&
            (identical(other.lastCalculatedAt, lastCalculatedAt) ||
                other.lastCalculatedAt == lastCalculatedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, totalScore,
      lastCalculatedAt, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CareerFitnessModelImplCopyWith<_$CareerFitnessModelImpl> get copyWith =>
      __$$CareerFitnessModelImplCopyWithImpl<_$CareerFitnessModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CareerFitnessModelImplToJson(
      this,
    );
  }
}

abstract class _CareerFitnessModel implements CareerFitnessModel {
  const factory _CareerFitnessModel(
          {required final String id,
          @JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'total_score') final int totalScore,
          @JsonKey(name: 'last_calculated_at') final DateTime? lastCalculatedAt,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$CareerFitnessModelImpl;

  factory _CareerFitnessModel.fromJson(Map<String, dynamic> json) =
      _$CareerFitnessModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'total_score')
  int get totalScore;
  @override
  @JsonKey(name: 'last_calculated_at')
  DateTime? get lastCalculatedAt;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$CareerFitnessModelImplCopyWith<_$CareerFitnessModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
