// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SongImpl _$$SongImplFromJson(Map<String, dynamic> json) => _$SongImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      artistId: json['artistId'] as String,
      duration: (json['duration'] as num).toInt(),
      url: json['url'] as String,
      token: json['token'] as String? ?? '',
      cover: json['cover'] as String?,
      uploadTime: (json['uploadTime'] as num).toInt(),
      description: json['description'] as String?,
      listenCount: (json['listenCount'] as num?)?.toInt() ?? 0,
      lyric: json['lyric'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      otherArtist: (json['otherArtist'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$SongImplToJson(_$SongImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'artistId': instance.artistId,
      'duration': instance.duration,
      'url': instance.url,
      'token': instance.token,
      'cover': instance.cover,
      'uploadTime': instance.uploadTime,
      'description': instance.description,
      'listenCount': instance.listenCount,
      'lyric': instance.lyric,
      'tags': instance.tags,
      'otherArtist': instance.otherArtist,
    };
