// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'play_list_extra_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlayListExtraData _$PlayListExtraDataFromJson(Map<String, dynamic> json) {
  return _PlayListExtraData.fromJson(json);
}

/// @nodoc
mixin _$PlayListExtraData {
  PlaylistType get type => throw _privateConstructorUsedError;
  String get ownerId => throw _privateConstructorUsedError;
  int get createdAt => throw _privateConstructorUsedError;
  int get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlayListExtraDataCopyWith<PlayListExtraData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlayListExtraDataCopyWith<$Res> {
  factory $PlayListExtraDataCopyWith(
          PlayListExtraData value, $Res Function(PlayListExtraData) then) =
      _$PlayListExtraDataCopyWithImpl<$Res, PlayListExtraData>;
  @useResult
  $Res call({PlaylistType type, String ownerId, int createdAt, int updatedAt});
}

/// @nodoc
class _$PlayListExtraDataCopyWithImpl<$Res, $Val extends PlayListExtraData>
    implements $PlayListExtraDataCopyWith<$Res> {
  _$PlayListExtraDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? ownerId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PlaylistType,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlayListExtraDataImplCopyWith<$Res>
    implements $PlayListExtraDataCopyWith<$Res> {
  factory _$$PlayListExtraDataImplCopyWith(_$PlayListExtraDataImpl value,
          $Res Function(_$PlayListExtraDataImpl) then) =
      __$$PlayListExtraDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({PlaylistType type, String ownerId, int createdAt, int updatedAt});
}

/// @nodoc
class __$$PlayListExtraDataImplCopyWithImpl<$Res>
    extends _$PlayListExtraDataCopyWithImpl<$Res, _$PlayListExtraDataImpl>
    implements _$$PlayListExtraDataImplCopyWith<$Res> {
  __$$PlayListExtraDataImplCopyWithImpl(_$PlayListExtraDataImpl _value,
      $Res Function(_$PlayListExtraDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? ownerId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$PlayListExtraDataImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PlaylistType,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$PlayListExtraDataImpl implements _PlayListExtraData {
  const _$PlayListExtraDataImpl(
      {this.type = PlaylistType.playlist,
      required this.ownerId,
      required this.createdAt,
      required this.updatedAt});

  factory _$PlayListExtraDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlayListExtraDataImplFromJson(json);

  @override
  @JsonKey()
  final PlaylistType type;
  @override
  final String ownerId;
  @override
  final int createdAt;
  @override
  final int updatedAt;

  @override
  String toString() {
    return 'PlayListExtraData(type: $type, ownerId: $ownerId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayListExtraDataImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, type, ownerId, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayListExtraDataImplCopyWith<_$PlayListExtraDataImpl> get copyWith =>
      __$$PlayListExtraDataImplCopyWithImpl<_$PlayListExtraDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlayListExtraDataImplToJson(
      this,
    );
  }
}

abstract class _PlayListExtraData implements PlayListExtraData {
  const factory _PlayListExtraData(
      {final PlaylistType type,
      required final String ownerId,
      required final int createdAt,
      required final int updatedAt}) = _$PlayListExtraDataImpl;

  factory _PlayListExtraData.fromJson(Map<String, dynamic> json) =
      _$PlayListExtraDataImpl.fromJson;

  @override
  PlaylistType get type;
  @override
  String get ownerId;
  @override
  int get createdAt;
  @override
  int get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$PlayListExtraDataImplCopyWith<_$PlayListExtraDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
