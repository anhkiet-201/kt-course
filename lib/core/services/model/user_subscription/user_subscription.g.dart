// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_subscription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserSubscriptionImpl _$$UserSubscriptionImplFromJson(
        Map<String, dynamic> json) =>
    _$UserSubscriptionImpl(
      id: json['id'] as String,
      paymentIntentClientSecret: json['paymentIntentClientSecret'] as String,
      paidDate: json['paidDate'] as int,
      expiredDate: json['expiredDate'] as int,
      plans: SubscriptionPlans.fromJson(json['plans'] as Map<String, dynamic>),
      paidStatus:
          $enumDecodeNullable(_$PaidStatusEnumMap, json['paidStatus']) ??
              PaidStatus.pending,
    );

Map<String, dynamic> _$$UserSubscriptionImplToJson(
        _$UserSubscriptionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'paymentIntentClientSecret': instance.paymentIntentClientSecret,
      'paidDate': instance.paidDate,
      'expiredDate': instance.expiredDate,
      'plans': instance.plans.toJson(),
      'paidStatus': _$PaidStatusEnumMap[instance.paidStatus]!,
    };

const _$PaidStatusEnumMap = {
  PaidStatus.pending: 'pending',
  PaidStatus.paid: 'paid',
};
