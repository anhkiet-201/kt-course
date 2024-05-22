// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_flag.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReportFlagImpl _$$ReportFlagImplFromJson(Map<String, dynamic> json) =>
    _$ReportFlagImpl(
      id: json['id'] as String,
      uid: json['uid'] as String,
      songId: json['songId'] as String,
      reason: json['reason'] as String,
    );

Map<String, dynamic> _$$ReportFlagImplToJson(_$ReportFlagImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uid': instance.uid,
      'songId': instance.songId,
      'reason': instance.reason,
    };
