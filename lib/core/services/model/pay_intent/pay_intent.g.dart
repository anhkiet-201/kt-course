// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pay_intent.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PayIntentImpl _$$PayIntentImplFromJson(Map<String, dynamic> json) =>
    _$PayIntentImpl(
      id: json['id'] as String,
      amount: json['amount'] as num,
      clientSecret: json['client_secret'] as String,
      stripeId: json['customer'] as String,
      status: $enumDecodeNullable(_$PayStatusEnumMap, json['status']) ??
          PayStatus.requiresPaymentMethod,
      description: json['description'] as String,
      created: (json['created'] as num).toInt(),
    );

Map<String, dynamic> _$$PayIntentImplToJson(_$PayIntentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'client_secret': instance.clientSecret,
      'customer': instance.stripeId,
      'status': _$PayStatusEnumMap[instance.status]!,
      'description': instance.description,
      'created': instance.created,
    };

const _$PayStatusEnumMap = {
  PayStatus.canceled: 'canceled',
  PayStatus.processing: 'processing',
  PayStatus.requiresAction: 'requires_action',
  PayStatus.requiresCapture: 'requires_capture',
  PayStatus.requiresConfirmation: 'requires_confirmation',
  PayStatus.requiresPaymentMethod: 'requires_payment_method',
  PayStatus.succeeded: 'succeeded',
};
