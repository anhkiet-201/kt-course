// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      email: json['email'] as String,
      name: json['name'] as String,
      uuid: json['uuid'] as String,
      avatar: json['avatar'] as String?,
      phone: json['phone'] as String?,
      age: json['age'] as int?,
      artist: json['artist'] == null
          ? null
          : Artist.fromJson(json['artist'] as Map<String, dynamic>),
      gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']),
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'name': instance.name,
      'uuid': instance.uuid,
      'avatar': instance.avatar,
      'phone': instance.phone,
      'age': instance.age,
      'artist': instance.artist?.toJson(),
      'gender': _$GenderEnumMap[instance.gender],
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.feMale: 'feMale',
  Gender.nonBinary: 'nonBinary',
  Gender.other: 'other',
  Gender.preferNotToSay: 'preferNotToSay',
};
