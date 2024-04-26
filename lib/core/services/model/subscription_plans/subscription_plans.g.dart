// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_plans.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionPlansImpl _$$SubscriptionPlansImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionPlansImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toInt(),
      currency: json['currency'] as String? ?? 'vnd',
      availabilityTime: (json['availabilityTime'] as num?)?.toInt() ?? 1,
      descriptions: (json['descriptions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      type: $enumDecode(_$PlanTypeEnumMap, json['type']),
    );

Map<String, dynamic> _$$SubscriptionPlansImplToJson(
        _$SubscriptionPlansImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'currency': instance.currency,
      'availabilityTime': instance.availabilityTime,
      'descriptions': instance.descriptions,
      'type': _$PlanTypeEnumMap[instance.type]!,
    };

const _$PlanTypeEnumMap = {
  PlanType.week: 'week',
  PlanType.month: 'month',
  PlanType.year: 'year',
};
