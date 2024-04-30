// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'native_song.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NativeSong _$NativeSongFromJson(Map<String, dynamic> json) {
  return _NativeSong.fromJson(json);
}

/// @nodoc
mixin _$NativeSong {
  Song get song => throw _privateConstructorUsedError;
  Artist get artist => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NativeSongCopyWith<NativeSong> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NativeSongCopyWith<$Res> {
  factory $NativeSongCopyWith(
          NativeSong value, $Res Function(NativeSong) then) =
      _$NativeSongCopyWithImpl<$Res, NativeSong>;
  @useResult
  $Res call({Song song, Artist artist});

  $SongCopyWith<$Res> get song;
  $ArtistCopyWith<$Res> get artist;
}

/// @nodoc
class _$NativeSongCopyWithImpl<$Res, $Val extends NativeSong>
    implements $NativeSongCopyWith<$Res> {
  _$NativeSongCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? song = null,
    Object? artist = null,
  }) {
    return _then(_value.copyWith(
      song: null == song
          ? _value.song
          : song // ignore: cast_nullable_to_non_nullable
              as Song,
      artist: null == artist
          ? _value.artist
          : artist // ignore: cast_nullable_to_non_nullable
              as Artist,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SongCopyWith<$Res> get song {
    return $SongCopyWith<$Res>(_value.song, (value) {
      return _then(_value.copyWith(song: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ArtistCopyWith<$Res> get artist {
    return $ArtistCopyWith<$Res>(_value.artist, (value) {
      return _then(_value.copyWith(artist: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$NativeSongImplCopyWith<$Res>
    implements $NativeSongCopyWith<$Res> {
  factory _$$NativeSongImplCopyWith(
          _$NativeSongImpl value, $Res Function(_$NativeSongImpl) then) =
      __$$NativeSongImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Song song, Artist artist});

  @override
  $SongCopyWith<$Res> get song;
  @override
  $ArtistCopyWith<$Res> get artist;
}

/// @nodoc
class __$$NativeSongImplCopyWithImpl<$Res>
    extends _$NativeSongCopyWithImpl<$Res, _$NativeSongImpl>
    implements _$$NativeSongImplCopyWith<$Res> {
  __$$NativeSongImplCopyWithImpl(
      _$NativeSongImpl _value, $Res Function(_$NativeSongImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? song = null,
    Object? artist = null,
  }) {
    return _then(_$NativeSongImpl(
      song: null == song
          ? _value.song
          : song // ignore: cast_nullable_to_non_nullable
              as Song,
      artist: null == artist
          ? _value.artist
          : artist // ignore: cast_nullable_to_non_nullable
              as Artist,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$NativeSongImpl with DiagnosticableTreeMixin implements _NativeSong {
  _$NativeSongImpl({required this.song, required this.artist});

  factory _$NativeSongImpl.fromJson(Map<String, dynamic> json) =>
      _$$NativeSongImplFromJson(json);

  @override
  final Song song;
  @override
  final Artist artist;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'NativeSong(song: $song, artist: $artist)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'NativeSong'))
      ..add(DiagnosticsProperty('song', song))
      ..add(DiagnosticsProperty('artist', artist));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NativeSongImpl &&
            (identical(other.song, song) || other.song == song) &&
            (identical(other.artist, artist) || other.artist == artist));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, song, artist);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NativeSongImplCopyWith<_$NativeSongImpl> get copyWith =>
      __$$NativeSongImplCopyWithImpl<_$NativeSongImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NativeSongImplToJson(
      this,
    );
  }
}

abstract class _NativeSong implements NativeSong {
  factory _NativeSong(
      {required final Song song,
      required final Artist artist}) = _$NativeSongImpl;

  factory _NativeSong.fromJson(Map<String, dynamic> json) =
      _$NativeSongImpl.fromJson;

  @override
  Song get song;
  @override
  Artist get artist;
  @override
  @JsonKey(ignore: true)
  _$$NativeSongImplCopyWith<_$NativeSongImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
