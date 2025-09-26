// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentiment_comment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SentimentCommentImpl _$$SentimentCommentImplFromJson(
        Map<String, dynamic> json) =>
    _$SentimentCommentImpl(
      id: json['id'] as String,
      profile: SentimentProfileData.fromJson(
          json['profile'] as Map<String, dynamic>),
      content: json['content'] as String,
      metaData:
          SentimentMetaData.fromJson(json['meta_data'] as Map<String, dynamic>),
      replyCommentId: json['reply_comment'] as String?,
    );

Map<String, dynamic> _$$SentimentCommentImplToJson(
        _$SentimentCommentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'profile': instance.profile.toJson(),
      'content': instance.content,
      'meta_data': instance.metaData.toJson(),
      'reply_comment': instance.replyCommentId,
    };
