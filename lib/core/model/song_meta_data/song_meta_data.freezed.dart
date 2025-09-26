// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'song_meta_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SongMetaData _$SongMetaDataFromJson(Map<String, dynamic> json) {
  return _SongMetaData.fromJson(json);
}

/// @nodoc
mixin _$SongMetaData {
  String get songId => throw _privateConstructorUsedError;
  int get lastUpdate => throw _privateConstructorUsedError;
  int get numberAddPlaylist => throw _privateConstructorUsedError;
  int get publicDate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SongMetaDataCopyWith<SongMetaData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SongMetaDataCopyWith<$Res> {
  factory $SongMetaDataCopyWith(
          SongMetaData value, $Res Function(SongMetaData) then) =
      _$SongMetaDataCopyWithImpl<$Res, SongMetaData>;
  @useResult
  $Res call(
      {String songId, int lastUpdate, int numberAddPlaylist, int publicDate});
}

/// @nodoc
class _$SongMetaDataCopyWithImpl<$Res, $Val extends SongMetaData>
    implements $SongMetaDataCopyWith<$Res> {
  _$SongMetaDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? songId = null,
    Object? lastUpdate = null,
    Object? numberAddPlaylist = null,
    Object? publicDate = null,
  }) {
    return _then(_value.copyWith(
      songId: null == songId
          ? _value.songId
          : songId // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdate: null == lastUpdate
          ? _value.lastUpdate
          : lastUpdate // ignore: cast_nullable_to_non_nullable
              as int,
      numberAddPlaylist: null == numberAddPlaylist
          ? _value.numberAddPlaylist
          : numberAddPlaylist // ignore: cast_nullable_to_non_nullable
              as int,
      publicDate: null == publicDate
          ? _value.publicDate
          : publicDate // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SongMetaDataImplCopyWith<$Res>
    implements $SongMetaDataCopyWith<$Res> {
  factory _$$SongMetaDataImplCopyWith(
          _$SongMetaDataImpl value, $Res Function(_$SongMetaDataImpl) then) =
      __$$SongMetaDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String songId, int lastUpdate, int numberAddPlaylist, int publicDate});
}

/// @nodoc
class __$$SongMetaDataImplCopyWithImpl<$Res>
    extends _$SongMetaDataCopyWithImpl<$Res, _$SongMetaDataImpl>
    implements _$$SongMetaDataImplCopyWith<$Res> {
  __$$SongMetaDataImplCopyWithImpl(
      _$SongMetaDataImpl _value, $Res Function(_$SongMetaDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? songId = null,
    Object? lastUpdate = null,
    Object? numberAddPlaylist = null,
    Object? publicDate = null,
  }) {
    return _then(_$SongMetaDataImpl(
      songId: null == songId
          ? _value.songId
          : songId // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdate: null == lastUpdate
          ? _value.lastUpdate
          : lastUpdate // ignore: cast_nullable_to_non_nullable
              as int,
      numberAddPlaylist: null == numberAddPlaylist
          ? _value.numberAddPlaylist
          : numberAddPlaylist // ignore: cast_nullable_to_non_nullable
              as int,
      publicDate: null == publicDate
          ? _value.publicDate
          : publicDate // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SongMetaDataImpl with DiagnosticableTreeMixin implements _SongMetaData {
  const _$SongMetaDataImpl(
      {required this.songId,
      required this.lastUpdate,
      required this.numberAddPlaylist,
      required this.publicDate});

  factory _$SongMetaDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SongMetaDataImplFromJson(json);

  @override
  final String songId;
  @override
  final int lastUpdate;
  @override
  final int numberAddPlaylist;
  @override
  final int publicDate;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SongMetaData(songId: $songId, lastUpdate: $lastUpdate, numberAddPlaylist: $numberAddPlaylist, publicDate: $publicDate)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SongMetaData'))
      ..add(DiagnosticsProperty('songId', songId))
      ..add(DiagnosticsProperty('lastUpdate', lastUpdate))
      ..add(DiagnosticsProperty('numberAddPlaylist', numberAddPlaylist))
      ..add(DiagnosticsProperty('publicDate', publicDate));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SongMetaDataImpl &&
            (identical(other.songId, songId) || other.songId == songId) &&
            (identical(other.lastUpdate, lastUpdate) ||
                other.lastUpdate == lastUpdate) &&
            (identical(other.numberAddPlaylist, numberAddPlaylist) ||
                other.numberAddPlaylist == numberAddPlaylist) &&
            (identical(other.publicDate, publicDate) ||
                other.publicDate == publicDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, songId, lastUpdate, numberAddPlaylist, publicDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SongMetaDataImplCopyWith<_$SongMetaDataImpl> get copyWith =>
      __$$SongMetaDataImplCopyWithImpl<_$SongMetaDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SongMetaDataImplToJson(
      this,
    );
  }
}

abstract class _SongMetaData implements SongMetaData {
  const factory _SongMetaData(
      {required final String songId,
      required final int lastUpdate,
      required final int numberAddPlaylist,
      required final int publicDate}) = _$SongMetaDataImpl;

  factory _SongMetaData.fromJson(Map<String, dynamic> json) =
      _$SongMetaDataImpl.fromJson;

  @override
  String get songId;
  @override
  int get lastUpdate;
  @override
  int get numberAddPlaylist;
  @override
  int get publicDate;
  @override
  @JsonKey(ignore: true)
  _$$SongMetaDataImplCopyWith<_$SongMetaDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
