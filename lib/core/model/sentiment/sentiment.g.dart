// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentiment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SentimentImpl _$$SentimentImplFromJson(Map<String, dynamic> json) =>
    _$SentimentImpl(
      id: json['id'] as String,
      profile: SentimentProfileData.fromJson(
          json['profile'] as Map<String, dynamic>),
      content: json['content'] as String?,
      sentimentMedia: (json['sentiment_media'] as List<dynamic>?)
          ?.map((e) => SentimentMedia.fromJson(e as Map<String, dynamic>))
          .toList(),
      metaData:
          SentimentMetaData.fromJson(json['meta_data'] as Map<String, dynamic>),
      isPublic: json['isPublic'] as bool? ?? false,
    );

Map<String, dynamic> _$$SentimentImplToJson(_$SentimentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'profile': instance.profile.toJson(),
      'content': instance.content,
      'sentiment_media':
          instance.sentimentMedia?.map((e) => e.toJson()).toList(),
      'meta_data': instance.metaData.toJson(),
      'isPublic': instance.isPublic,
    };
