// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      email: json['email'] as String,
      name: json['name'] as String,
      uuid: json['uuid'] as String,
      following: (json['following'] as num?)?.toInt() ?? 0,
      follower: (json['follower'] as num?)?.toInt() ?? 0,
      stripeId: json['stripeId'] as String?,
      stripeLink: json['stripeLink'] as String?,
      avatar: json['avatar'] as String?,
      phone: json['phone'] as String?,
      age: (json['age'] as num?)?.toInt(),
      artistId: json['artistId'] as String?,
      gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']),
      subscription: json['subscription'] == null
          ? null
          : UserSubscription.fromJson(
              json['subscription'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'name': instance.name,
      'uuid': instance.uuid,
      'following': instance.following,
      'follower': instance.follower,
      'stripeId': instance.stripeId,
      'stripeLink': instance.stripeLink,
      'avatar': instance.avatar,
      'phone': instance.phone,
      'age': instance.age,
      'artistId': instance.artistId,
      'gender': _$GenderEnumMap[instance.gender],
      'subscription': instance.subscription?.toJson(),
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
  Gender.nonBinary: 'nonBinary',
  Gender.other: 'other',
  Gender.preferNotToSay: 'preferNotToSay',
};
