// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sentiment_reaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SentimentReactionImpl _$$SentimentReactionImplFromJson(
        Map<String, dynamic> json) =>
    _$SentimentReactionImpl(
      id: json['id'] as String,
      profile: SentimentProfileData.fromJson(
          json['profile'] as Map<String, dynamic>),
      createAt: (json['create_at'] as num).toInt(),
      updatedAt: (json['updated_at'] as num).toInt(),
    );

Map<String, dynamic> _$$SentimentReactionImplToJson(
        _$SentimentReactionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'profile': instance.profile.toJson(),
      'create_at': instance.createAt,
      'updated_at': instance.updatedAt,
    };
