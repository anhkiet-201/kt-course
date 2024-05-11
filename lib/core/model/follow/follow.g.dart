// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follow.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FollowImpl _$$FollowImplFromJson(Map<String, dynamic> json) => _$FollowImpl(
      id: json['id'] as String,
      followId: json['followId'] as String,
      type: $enumDecode(_$FollowTypeEnumMap, json['type']),
      time: (json['time'] as num).toInt(),
      uid: json['uid'] as String,
    );

Map<String, dynamic> _$$FollowImplToJson(_$FollowImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'followId': instance.followId,
      'type': _$FollowTypeEnumMap[instance.type]!,
      'time': instance.time,
      'uid': instance.uid,
    };

const _$FollowTypeEnumMap = {
  FollowType.user: 'user',
  FollowType.artist: 'artist',
};
