// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'career_momentum_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CareerMomentumModel _$CareerMomentumModelFromJson(Map<String, dynamic> json) {
  return _CareerMomentumModel.fromJson(json);
}

/// @nodoc
mixin _$CareerMomentumModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'weekly_delta')
  int get weeklyDelta => throw _privateConstructorUsedError;
  @JsonKey(name: 'streak_days')
  int get streakDays => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CareerMomentumModelCopyWith<CareerMomentumModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CareerMomentumModelCopyWith<$Res> {
  factory $CareerMomentumModelCopyWith(
          CareerMomentumModel value, $Res Function(CareerMomentumModel) then) =
      _$CareerMomentumModelCopyWithImpl<$Res, CareerMomentumModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'weekly_delta') int weeklyDelta,
      @JsonKey(name: 'streak_days') int streakDays,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$CareerMomentumModelCopyWithImpl<$Res, $Val extends CareerMomentumModel>
    implements $CareerMomentumModelCopyWith<$Res> {
  _$CareerMomentumModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? weeklyDelta = null,
    Object? streakDays = null,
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
      weeklyDelta: null == weeklyDelta
          ? _value.weeklyDelta
          : weeklyDelta // ignore: cast_nullable_to_non_nullable
              as int,
      streakDays: null == streakDays
          ? _value.streakDays
          : streakDays // ignore: cast_nullable_to_non_nullable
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
abstract class _$$CareerMomentumModelImplCopyWith<$Res>
    implements $CareerMomentumModelCopyWith<$Res> {
  factory _$$CareerMomentumModelImplCopyWith(_$CareerMomentumModelImpl value,
          $Res Function(_$CareerMomentumModelImpl) then) =
      __$$CareerMomentumModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'weekly_delta') int weeklyDelta,
      @JsonKey(name: 'streak_days') int streakDays,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$CareerMomentumModelImplCopyWithImpl<$Res>
    extends _$CareerMomentumModelCopyWithImpl<$Res, _$CareerMomentumModelImpl>
    implements _$$CareerMomentumModelImplCopyWith<$Res> {
  __$$CareerMomentumModelImplCopyWithImpl(_$CareerMomentumModelImpl _value,
      $Res Function(_$CareerMomentumModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? weeklyDelta = null,
    Object? streakDays = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$CareerMomentumModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      weeklyDelta: null == weeklyDelta
          ? _value.weeklyDelta
          : weeklyDelta // ignore: cast_nullable_to_non_nullable
              as int,
      streakDays: null == streakDays
          ? _value.streakDays
          : streakDays // ignore: cast_nullable_to_non_nullable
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
class _$CareerMomentumModelImpl implements _CareerMomentumModel {
  const _$CareerMomentumModelImpl(
      {required this.id,
      @JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'weekly_delta') this.weeklyDelta = 0,
      @JsonKey(name: 'streak_days') this.streakDays = 0,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$CareerMomentumModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$CareerMomentumModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'weekly_delta')
  final int weeklyDelta;
  @override
  @JsonKey(name: 'streak_days')
  final int streakDays;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CareerMomentumModel(id: $id, userId: $userId, weeklyDelta: $weeklyDelta, streakDays: $streakDays, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CareerMomentumModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.weeklyDelta, weeklyDelta) ||
                other.weeklyDelta == weeklyDelta) &&
            (identical(other.streakDays, streakDays) ||
                other.streakDays == streakDays) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, userId, weeklyDelta, streakDays, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CareerMomentumModelImplCopyWith<_$CareerMomentumModelImpl> get copyWith =>
      __$$CareerMomentumModelImplCopyWithImpl<_$CareerMomentumModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CareerMomentumModelImplToJson(
      this,
    );
  }
}

abstract class _CareerMomentumModel implements CareerMomentumModel {
  const factory _CareerMomentumModel(
          {required final String id,
          @JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'weekly_delta') final int weeklyDelta,
          @JsonKey(name: 'streak_days') final int streakDays,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$CareerMomentumModelImpl;

  factory _CareerMomentumModel.fromJson(Map<String, dynamic> json) =
      _$CareerMomentumModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'weekly_delta')
  int get weeklyDelta;
  @override
  @JsonKey(name: 'streak_days')
  int get streakDays;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$CareerMomentumModelImplCopyWith<_$CareerMomentumModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
