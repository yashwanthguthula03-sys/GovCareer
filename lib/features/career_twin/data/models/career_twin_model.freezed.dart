// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'career_twin_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CareerTwin _$CareerTwinFromJson(Map<String, dynamic> json) {
  return _CareerTwin.fromJson(json);
}

/// @nodoc
mixin _$CareerTwin {
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'target_role')
  String? get targetRole => throw _privateConstructorUsedError;
  @JsonKey(name: 'target_country')
  String? get targetCountry => throw _privateConstructorUsedError;
  @JsonKey(name: 'current_status')
  String? get currentStatus => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CareerTwinCopyWith<CareerTwin> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CareerTwinCopyWith<$Res> {
  factory $CareerTwinCopyWith(
          CareerTwin value, $Res Function(CareerTwin) then) =
      _$CareerTwinCopyWithImpl<$Res, CareerTwin>;
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'target_role') String? targetRole,
      @JsonKey(name: 'target_country') String? targetCountry,
      @JsonKey(name: 'current_status') String? currentStatus});
}

/// @nodoc
class _$CareerTwinCopyWithImpl<$Res, $Val extends CareerTwin>
    implements $CareerTwinCopyWith<$Res> {
  _$CareerTwinCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? targetRole = freezed,
    Object? targetCountry = freezed,
    Object? currentStatus = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      targetRole: freezed == targetRole
          ? _value.targetRole
          : targetRole // ignore: cast_nullable_to_non_nullable
              as String?,
      targetCountry: freezed == targetCountry
          ? _value.targetCountry
          : targetCountry // ignore: cast_nullable_to_non_nullable
              as String?,
      currentStatus: freezed == currentStatus
          ? _value.currentStatus
          : currentStatus // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CareerTwinImplCopyWith<$Res>
    implements $CareerTwinCopyWith<$Res> {
  factory _$$CareerTwinImplCopyWith(
          _$CareerTwinImpl value, $Res Function(_$CareerTwinImpl) then) =
      __$$CareerTwinImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'target_role') String? targetRole,
      @JsonKey(name: 'target_country') String? targetCountry,
      @JsonKey(name: 'current_status') String? currentStatus});
}

/// @nodoc
class __$$CareerTwinImplCopyWithImpl<$Res>
    extends _$CareerTwinCopyWithImpl<$Res, _$CareerTwinImpl>
    implements _$$CareerTwinImplCopyWith<$Res> {
  __$$CareerTwinImplCopyWithImpl(
      _$CareerTwinImpl _value, $Res Function(_$CareerTwinImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? targetRole = freezed,
    Object? targetCountry = freezed,
    Object? currentStatus = freezed,
  }) {
    return _then(_$CareerTwinImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      targetRole: freezed == targetRole
          ? _value.targetRole
          : targetRole // ignore: cast_nullable_to_non_nullable
              as String?,
      targetCountry: freezed == targetCountry
          ? _value.targetCountry
          : targetCountry // ignore: cast_nullable_to_non_nullable
              as String?,
      currentStatus: freezed == currentStatus
          ? _value.currentStatus
          : currentStatus // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CareerTwinImpl implements _CareerTwin {
  const _$CareerTwinImpl(
      {@JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'target_role') this.targetRole,
      @JsonKey(name: 'target_country') this.targetCountry,
      @JsonKey(name: 'current_status') this.currentStatus});

  factory _$CareerTwinImpl.fromJson(Map<String, dynamic> json) =>
      _$$CareerTwinImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'target_role')
  final String? targetRole;
  @override
  @JsonKey(name: 'target_country')
  final String? targetCountry;
  @override
  @JsonKey(name: 'current_status')
  final String? currentStatus;

  @override
  String toString() {
    return 'CareerTwin(userId: $userId, targetRole: $targetRole, targetCountry: $targetCountry, currentStatus: $currentStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CareerTwinImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.targetRole, targetRole) ||
                other.targetRole == targetRole) &&
            (identical(other.targetCountry, targetCountry) ||
                other.targetCountry == targetCountry) &&
            (identical(other.currentStatus, currentStatus) ||
                other.currentStatus == currentStatus));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, userId, targetRole, targetCountry, currentStatus);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CareerTwinImplCopyWith<_$CareerTwinImpl> get copyWith =>
      __$$CareerTwinImplCopyWithImpl<_$CareerTwinImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CareerTwinImplToJson(
      this,
    );
  }
}

abstract class _CareerTwin implements CareerTwin {
  const factory _CareerTwin(
          {@JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'target_role') final String? targetRole,
          @JsonKey(name: 'target_country') final String? targetCountry,
          @JsonKey(name: 'current_status') final String? currentStatus}) =
      _$CareerTwinImpl;

  factory _CareerTwin.fromJson(Map<String, dynamic> json) =
      _$CareerTwinImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'target_role')
  String? get targetRole;
  @override
  @JsonKey(name: 'target_country')
  String? get targetCountry;
  @override
  @JsonKey(name: 'current_status')
  String? get currentStatus;
  @override
  @JsonKey(ignore: true)
  _$$CareerTwinImplCopyWith<_$CareerTwinImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
