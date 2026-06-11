// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evidence_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EvidenceModel _$EvidenceModelFromJson(Map<String, dynamic> json) {
  return _EvidenceModel.fromJson(json);
}

/// @nodoc
mixin _$EvidenceModel {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_mission_id')
  String get userMissionId => throw _privateConstructorUsedError;
  @JsonKey(name: 'proof_url')
  String? get proofUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'verification_status')
  String get verificationStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EvidenceModelCopyWith<EvidenceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EvidenceModelCopyWith<$Res> {
  factory $EvidenceModelCopyWith(
          EvidenceModel value, $Res Function(EvidenceModel) then) =
      _$EvidenceModelCopyWithImpl<$Res, EvidenceModel>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'user_mission_id') String userMissionId,
      @JsonKey(name: 'proof_url') String? proofUrl,
      @JsonKey(name: 'verification_status') String verificationStatus,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$EvidenceModelCopyWithImpl<$Res, $Val extends EvidenceModel>
    implements $EvidenceModelCopyWith<$Res> {
  _$EvidenceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? userMissionId = null,
    Object? proofUrl = freezed,
    Object? verificationStatus = null,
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
      userMissionId: null == userMissionId
          ? _value.userMissionId
          : userMissionId // ignore: cast_nullable_to_non_nullable
              as String,
      proofUrl: freezed == proofUrl
          ? _value.proofUrl
          : proofUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      verificationStatus: null == verificationStatus
          ? _value.verificationStatus
          : verificationStatus // ignore: cast_nullable_to_non_nullable
              as String,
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
abstract class _$$EvidenceModelImplCopyWith<$Res>
    implements $EvidenceModelCopyWith<$Res> {
  factory _$$EvidenceModelImplCopyWith(
          _$EvidenceModelImpl value, $Res Function(_$EvidenceModelImpl) then) =
      __$$EvidenceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'user_mission_id') String userMissionId,
      @JsonKey(name: 'proof_url') String? proofUrl,
      @JsonKey(name: 'verification_status') String verificationStatus,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$EvidenceModelImplCopyWithImpl<$Res>
    extends _$EvidenceModelCopyWithImpl<$Res, _$EvidenceModelImpl>
    implements _$$EvidenceModelImplCopyWith<$Res> {
  __$$EvidenceModelImplCopyWithImpl(
      _$EvidenceModelImpl _value, $Res Function(_$EvidenceModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? userMissionId = null,
    Object? proofUrl = freezed,
    Object? verificationStatus = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$EvidenceModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      userMissionId: null == userMissionId
          ? _value.userMissionId
          : userMissionId // ignore: cast_nullable_to_non_nullable
              as String,
      proofUrl: freezed == proofUrl
          ? _value.proofUrl
          : proofUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      verificationStatus: null == verificationStatus
          ? _value.verificationStatus
          : verificationStatus // ignore: cast_nullable_to_non_nullable
              as String,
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
class _$EvidenceModelImpl implements _EvidenceModel {
  const _$EvidenceModelImpl(
      {required this.id,
      @JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'user_mission_id') required this.userMissionId,
      @JsonKey(name: 'proof_url') this.proofUrl,
      @JsonKey(name: 'verification_status') this.verificationStatus = 'PENDING',
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$EvidenceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EvidenceModelImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'user_mission_id')
  final String userMissionId;
  @override
  @JsonKey(name: 'proof_url')
  final String? proofUrl;
  @override
  @JsonKey(name: 'verification_status')
  final String verificationStatus;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'EvidenceModel(id: $id, userId: $userId, userMissionId: $userMissionId, proofUrl: $proofUrl, verificationStatus: $verificationStatus, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EvidenceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userMissionId, userMissionId) ||
                other.userMissionId == userMissionId) &&
            (identical(other.proofUrl, proofUrl) ||
                other.proofUrl == proofUrl) &&
            (identical(other.verificationStatus, verificationStatus) ||
                other.verificationStatus == verificationStatus) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, userMissionId,
      proofUrl, verificationStatus, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EvidenceModelImplCopyWith<_$EvidenceModelImpl> get copyWith =>
      __$$EvidenceModelImplCopyWithImpl<_$EvidenceModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EvidenceModelImplToJson(
      this,
    );
  }
}

abstract class _EvidenceModel implements EvidenceModel {
  const factory _EvidenceModel(
          {required final String id,
          @JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'user_mission_id') required final String userMissionId,
          @JsonKey(name: 'proof_url') final String? proofUrl,
          @JsonKey(name: 'verification_status') final String verificationStatus,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$EvidenceModelImpl;

  factory _EvidenceModel.fromJson(Map<String, dynamic> json) =
      _$EvidenceModelImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'user_mission_id')
  String get userMissionId;
  @override
  @JsonKey(name: 'proof_url')
  String? get proofUrl;
  @override
  @JsonKey(name: 'verification_status')
  String get verificationStatus;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$EvidenceModelImplCopyWith<_$EvidenceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
