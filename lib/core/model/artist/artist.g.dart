// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'artist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ArtistImpl _$$ArtistImplFromJson(Map<String, dynamic> json) => _$ArtistImpl(
      id: json['id'] as String,
      uid: json['uid'] as String?,
      name: json['name'] as String,
      following: (json['following'] as num?)?.toInt() ?? 0,
      follower: (json['follower'] as num?)?.toInt() ?? 0,
      thumbnail: json['thumbnail'] as String,
      totalListenCount: (json['totalListenCount'] as num?)?.toInt() ?? 0,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$ArtistImplToJson(_$ArtistImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uid': instance.uid,
      'name': instance.name,
      'following': instance.following,
      'follower': instance.follower,
      'thumbnail': instance.thumbnail,
      'totalListenCount': instance.totalListenCount,
      'description': instance.description,
    };
