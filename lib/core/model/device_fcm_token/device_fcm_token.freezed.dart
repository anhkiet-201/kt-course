// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_fcm_token.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeviceFcmToken _$DeviceFcmTokenFromJson(Map<String, dynamic> json) {
  return _DeviceFcmToken.fromJson(json);
}

/// @nodoc
mixin _$DeviceFcmToken {
  String get deviceId => throw _privateConstructorUsedError;
  String get deviceName => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeviceFcmTokenCopyWith<DeviceFcmToken> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceFcmTokenCopyWith<$Res> {
  factory $DeviceFcmTokenCopyWith(
          DeviceFcmToken value, $Res Function(DeviceFcmToken) then) =
      _$DeviceFcmTokenCopyWithImpl<$Res, DeviceFcmToken>;
  @useResult
  $Res call({String deviceId, String deviceName, String token});
}

/// @nodoc
class _$DeviceFcmTokenCopyWithImpl<$Res, $Val extends DeviceFcmToken>
    implements $DeviceFcmTokenCopyWith<$Res> {
  _$DeviceFcmTokenCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? deviceName = null,
    Object? token = null,
  }) {
    return _then(_value.copyWith(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceFcmTokenImplCopyWith<$Res>
    implements $DeviceFcmTokenCopyWith<$Res> {
  factory _$$DeviceFcmTokenImplCopyWith(_$DeviceFcmTokenImpl value,
          $Res Function(_$DeviceFcmTokenImpl) then) =
      __$$DeviceFcmTokenImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String deviceId, String deviceName, String token});
}

/// @nodoc
class __$$DeviceFcmTokenImplCopyWithImpl<$Res>
    extends _$DeviceFcmTokenCopyWithImpl<$Res, _$DeviceFcmTokenImpl>
    implements _$$DeviceFcmTokenImplCopyWith<$Res> {
  __$$DeviceFcmTokenImplCopyWithImpl(
      _$DeviceFcmTokenImpl _value, $Res Function(_$DeviceFcmTokenImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? deviceName = null,
    Object? token = null,
  }) {
    return _then(_$DeviceFcmTokenImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$DeviceFcmTokenImpl
    with DiagnosticableTreeMixin
    implements _DeviceFcmToken {
  const _$DeviceFcmTokenImpl(
      {required this.deviceId, required this.deviceName, required this.token});

  factory _$DeviceFcmTokenImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceFcmTokenImplFromJson(json);

  @override
  final String deviceId;
  @override
  final String deviceName;
  @override
  final String token;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'DeviceFcmToken(deviceId: $deviceId, deviceName: $deviceName, token: $token)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'DeviceFcmToken'))
      ..add(DiagnosticsProperty('deviceId', deviceId))
      ..add(DiagnosticsProperty('deviceName', deviceName))
      ..add(DiagnosticsProperty('token', token));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceFcmTokenImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.token, token) || other.token == token));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, deviceId, deviceName, token);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceFcmTokenImplCopyWith<_$DeviceFcmTokenImpl> get copyWith =>
      __$$DeviceFcmTokenImplCopyWithImpl<_$DeviceFcmTokenImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceFcmTokenImplToJson(
      this,
    );
  }
}

abstract class _DeviceFcmToken implements DeviceFcmToken {
  const factory _DeviceFcmToken(
      {required final String deviceId,
      required final String deviceName,
      required final String token}) = _$DeviceFcmTokenImpl;

  factory _DeviceFcmToken.fromJson(Map<String, dynamic> json) =
      _$DeviceFcmTokenImpl.fromJson;

  @override
  String get deviceId;
  @override
  String get deviceName;
  @override
  String get token;
  @override
  @JsonKey(ignore: true)
  _$$DeviceFcmTokenImplCopyWith<_$DeviceFcmTokenImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
