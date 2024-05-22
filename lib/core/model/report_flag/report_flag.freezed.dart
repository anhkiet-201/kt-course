// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_flag.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReportFlag _$ReportFlagFromJson(Map<String, dynamic> json) {
  return _ReportFlag.fromJson(json);
}

/// @nodoc
mixin _$ReportFlag {
  String get id => throw _privateConstructorUsedError;
  String get uid => throw _privateConstructorUsedError;
  String get songId => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReportFlagCopyWith<ReportFlag> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportFlagCopyWith<$Res> {
  factory $ReportFlagCopyWith(
          ReportFlag value, $Res Function(ReportFlag) then) =
      _$ReportFlagCopyWithImpl<$Res, ReportFlag>;
  @useResult
  $Res call({String id, String uid, String songId, String reason});
}

/// @nodoc
class _$ReportFlagCopyWithImpl<$Res, $Val extends ReportFlag>
    implements $ReportFlagCopyWith<$Res> {
  _$ReportFlagCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? uid = null,
    Object? songId = null,
    Object? reason = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      songId: null == songId
          ? _value.songId
          : songId // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReportFlagImplCopyWith<$Res>
    implements $ReportFlagCopyWith<$Res> {
  factory _$$ReportFlagImplCopyWith(
          _$ReportFlagImpl value, $Res Function(_$ReportFlagImpl) then) =
      __$$ReportFlagImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String uid, String songId, String reason});
}

/// @nodoc
class __$$ReportFlagImplCopyWithImpl<$Res>
    extends _$ReportFlagCopyWithImpl<$Res, _$ReportFlagImpl>
    implements _$$ReportFlagImplCopyWith<$Res> {
  __$$ReportFlagImplCopyWithImpl(
      _$ReportFlagImpl _value, $Res Function(_$ReportFlagImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? uid = null,
    Object? songId = null,
    Object? reason = null,
  }) {
    return _then(_$ReportFlagImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      songId: null == songId
          ? _value.songId
          : songId // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ReportFlagImpl with DiagnosticableTreeMixin implements _ReportFlag {
  const _$ReportFlagImpl(
      {required this.id,
      required this.uid,
      required this.songId,
      required this.reason});

  factory _$ReportFlagImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportFlagImplFromJson(json);

  @override
  final String id;
  @override
  final String uid;
  @override
  final String songId;
  @override
  final String reason;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ReportFlag(id: $id, uid: $uid, songId: $songId, reason: $reason)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ReportFlag'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('uid', uid))
      ..add(DiagnosticsProperty('songId', songId))
      ..add(DiagnosticsProperty('reason', reason));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportFlagImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.songId, songId) || other.songId == songId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, uid, songId, reason);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportFlagImplCopyWith<_$ReportFlagImpl> get copyWith =>
      __$$ReportFlagImplCopyWithImpl<_$ReportFlagImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportFlagImplToJson(
      this,
    );
  }
}

abstract class _ReportFlag implements ReportFlag {
  const factory _ReportFlag(
      {required final String id,
      required final String uid,
      required final String songId,
      required final String reason}) = _$ReportFlagImpl;

  factory _ReportFlag.fromJson(Map<String, dynamic> json) =
      _$ReportFlagImpl.fromJson;

  @override
  String get id;
  @override
  String get uid;
  @override
  String get songId;
  @override
  String get reason;
  @override
  @JsonKey(ignore: true)
  _$$ReportFlagImplCopyWith<_$ReportFlagImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
