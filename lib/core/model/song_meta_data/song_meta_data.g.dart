// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song_meta_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SongMetaDataImpl _$$SongMetaDataImplFromJson(Map<String, dynamic> json) =>
    _$SongMetaDataImpl(
      songId: json['songId'] as String,
      lastUpdate: (json['lastUpdate'] as num).toInt(),
      numberAddPlaylist: (json['numberAddPlaylist'] as num).toInt(),
      publicDate: (json['publicDate'] as num).toInt(),
    );

Map<String, dynamic> _$$SongMetaDataImplToJson(_$SongMetaDataImpl instance) =>
    <String, dynamic>{
      'songId': instance.songId,
      'lastUpdate': instance.lastUpdate,
      'numberAddPlaylist': instance.numberAddPlaylist,
      'publicDate': instance.publicDate,
    };
