// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'play_list_extra_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlayListExtraDataImpl _$$PlayListExtraDataImplFromJson(
        Map<String, dynamic> json) =>
    _$PlayListExtraDataImpl(
      type: $enumDecodeNullable(_$PlaylistTypeEnumMap, json['type']) ??
          PlaylistType.playlist,
      ownerId: json['ownerId'] as String,
      createdAt: (json['createdAt'] as num).toInt(),
      updatedAt: (json['updatedAt'] as num).toInt(),
    );

Map<String, dynamic> _$$PlayListExtraDataImplToJson(
        _$PlayListExtraDataImpl instance) =>
    <String, dynamic>{
      'type': _$PlaylistTypeEnumMap[instance.type]!,
      'ownerId': instance.ownerId,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

const _$PlaylistTypeEnumMap = {
  PlaylistType.playlist: 'playlist',
  PlaylistType.album: 'album',
};
