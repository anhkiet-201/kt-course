// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentiment_profile_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SentimentProfileDataImpl _$$SentimentProfileDataImplFromJson(
        Map<String, dynamic> json) =>
    _$SentimentProfileDataImpl(
      profileId: json['profileId'] as String,
      type: $enumDecodeNullable(_$SentimentProfileTypeEnumMap, json['type']) ??
          SentimentProfileType.user,
    );

Map<String, dynamic> _$$SentimentProfileDataImplToJson(
        _$SentimentProfileDataImpl instance) =>
    <String, dynamic>{
      'profileId': instance.profileId,
      'type': _$SentimentProfileTypeEnumMap[instance.type]!,
    };

const _$SentimentProfileTypeEnumMap = {
  SentimentProfileType.user: 'user',
  SentimentProfileType.artist: 'artist',
};
