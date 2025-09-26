// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'native_song.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NativeSongImpl _$$NativeSongImplFromJson(Map<String, dynamic> json) =>
    _$NativeSongImpl(
      song: Song.fromJson(json['song'] as Map<String, dynamic>),
      artist: Artist.fromJson(json['artist'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$NativeSongImplToJson(_$NativeSongImpl instance) =>
    <String, dynamic>{
      'song': instance.song.toJson(),
      'artist': instance.artist.toJson(),
    };
