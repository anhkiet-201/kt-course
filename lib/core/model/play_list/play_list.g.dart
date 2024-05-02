// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'play_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlayListImpl _$$PlayListImplFromJson(Map<String, dynamic> json) =>
    _$PlayListImpl(
      avatarPlaylist: json['avatarPlaylist'] as String?,
      description: json['description'] as String?,
      id: json['id'] as String,
      name: json['name'] as String,
      listenCount: (json['listenCount'] as num).toInt(),
      reactionCount: (json['reactionCount'] as num).toInt(),
      songs: (json['songs'] as List<dynamic>).map((e) => e as String).toList(),
      extraData:
          PlayListExtraData.fromJson(json['extraData'] as Map<String, dynamic>),
      isPublic: json['isPublic'] as bool? ?? false,
    );

Map<String, dynamic> _$$PlayListImplToJson(_$PlayListImpl instance) =>
    <String, dynamic>{
      'avatarPlaylist': instance.avatarPlaylist,
      'description': instance.description,
      'id': instance.id,
      'name': instance.name,
      'listenCount': instance.listenCount,
      'reactionCount': instance.reactionCount,
      'songs': instance.songs,
      'extraData': instance.extraData.toJson(),
      'isPublic': instance.isPublic,
    };
