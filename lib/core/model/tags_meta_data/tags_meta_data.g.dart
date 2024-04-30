// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tags_meta_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TagsMetaDataImpl _$$TagsMetaDataImplFromJson(Map<String, dynamic> json) =>
    _$TagsMetaDataImpl(
      name: json['name'] as String,
      lastUpdate: (json['lastUpdate'] as num).toInt(),
      numberOfUses: (json['numberOfUses'] as num).toInt(),
      publicDate: (json['publicDate'] as num).toInt(),
    );

Map<String, dynamic> _$$TagsMetaDataImplToJson(_$TagsMetaDataImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'lastUpdate': instance.lastUpdate,
      'numberOfUses': instance.numberOfUses,
      'publicDate': instance.publicDate,
    };
