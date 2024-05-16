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
      totalReaction: (json['total_reaction'] as num?)?.toInt() ?? 0,
      totalReply: (json['total_replay'] as num?)?.toInt() ?? 0,
      replyComments: (json['reply_comments'] as List<dynamic>?)
          ?.map((e) => SentimentComment.fromJson(e as Map<String, dynamic>))
          .toList(),
      reactions: (json['reactions'] as List<dynamic>?)
          ?.map((e) => SentimentReaction.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SentimentCommentImplToJson(
        _$SentimentCommentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'profile': instance.profile.toJson(),
      'content': instance.content,
      'total_reaction': instance.totalReaction,
      'total_replay': instance.totalReply,
      'reply_comments': instance.replyComments?.map((e) => e.toJson()).toList(),
      'reactions': instance.reactions?.map((e) => e.toJson()).toList(),
    };
