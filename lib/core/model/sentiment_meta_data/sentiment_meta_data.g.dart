// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentiment_meta_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SentimentMetaDataImpl _$$SentimentMetaDataImplFromJson(
        Map<String, dynamic> json) =>
    _$SentimentMetaDataImpl(
      createdAt: (json['created_at'] as num).toInt(),
      updatedAt: (json['updated_at'] as num).toInt(),
      totalReaction: (json['total_reaction'] as num?)?.toInt() ?? 0,
      totalComment: (json['total_comment'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SentimentMetaDataImplToJson(
        _$SentimentMetaDataImpl instance) =>
    <String, dynamic>{
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'total_reaction': instance.totalReaction,
      'total_comment': instance.totalComment,
    };
