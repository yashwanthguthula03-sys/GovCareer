// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_event_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AnalyticsEventModel _$AnalyticsEventModelFromJson(Map<String, dynamic> json) {
  return _AnalyticsEventModel.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsEventModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'event_name')
  String get eventName => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AnalyticsEventModelCopyWith<AnalyticsEventModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsEventModelCopyWith<$Res> {
  factory $AnalyticsEventModelCopyWith(
          AnalyticsEventModel value, $Res Function(AnalyticsEventModel) then) =
      _$AnalyticsEventModelCopyWithImpl<$Res, AnalyticsEventModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'event_name') String eventName,
      Map<String, dynamic>? metadata,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class _$AnalyticsEventModelCopyWithImpl<$Res, $Val extends AnalyticsEventModel>
    implements $AnalyticsEventModelCopyWith<$Res> {
  _$AnalyticsEventModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? eventName = null,
    Object? metadata = freezed,
    Object? createdAt = freezed,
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
      eventName: null == eventName
          ? _value.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AnalyticsEventModelImplCopyWith<$Res>
    implements $AnalyticsEventModelCopyWith<$Res> {
  factory _$$AnalyticsEventModelImplCopyWith(_$AnalyticsEventModelImpl value,
          $Res Function(_$AnalyticsEventModelImpl) then) =
      __$$AnalyticsEventModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'event_name') String eventName,
      Map<String, dynamic>? metadata,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class __$$AnalyticsEventModelImplCopyWithImpl<$Res>
    extends _$AnalyticsEventModelCopyWithImpl<$Res, _$AnalyticsEventModelImpl>
    implements _$$AnalyticsEventModelImplCopyWith<$Res> {
  __$$AnalyticsEventModelImplCopyWithImpl(_$AnalyticsEventModelImpl _value,
      $Res Function(_$AnalyticsEventModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? eventName = null,
    Object? metadata = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$AnalyticsEventModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      eventName: null == eventName
          ? _value.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsEventModelImpl implements _AnalyticsEventModel {
  const _$AnalyticsEventModelImpl(
      {required this.id,
      @JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'event_name') required this.eventName,
      final Map<String, dynamic>? metadata,
      @JsonKey(name: 'created_at') this.createdAt})
      : _metadata = metadata;

  factory _$AnalyticsEventModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalyticsEventModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'event_name')
  final String eventName;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'AnalyticsEventModel(id: $id, userId: $userId, eventName: $eventName, metadata: $metadata, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyticsEventModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.eventName, eventName) ||
                other.eventName == eventName) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, eventName,
      const DeepCollectionEquality().hash(_metadata), createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsEventModelImplCopyWith<_$AnalyticsEventModelImpl> get copyWith =>
      __$$AnalyticsEventModelImplCopyWithImpl<_$AnalyticsEventModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsEventModelImplToJson(
      this,
    );
  }
}

abstract class _AnalyticsEventModel implements AnalyticsEventModel {
  const factory _AnalyticsEventModel(
          {required final String id,
          @JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'event_name') required final String eventName,
          final Map<String, dynamic>? metadata,
          @JsonKey(name: 'created_at') final DateTime? createdAt}) =
      _$AnalyticsEventModelImpl;

  factory _AnalyticsEventModel.fromJson(Map<String, dynamic> json) =
      _$AnalyticsEventModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'event_name')
  String get eventName;
  @override
  Map<String, dynamic>? get metadata;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$AnalyticsEventModelImplCopyWith<_$AnalyticsEventModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
