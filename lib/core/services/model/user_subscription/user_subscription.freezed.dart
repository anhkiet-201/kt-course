// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_subscription.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

UserSubscription _$UserSubscriptionFromJson(Map<String, dynamic> json) {
  return _UserSubscription.fromJson(json);
}

/// @nodoc
mixin _$UserSubscription {
  String get id => throw _privateConstructorUsedError;
  String get paymentIntentClientSecret => throw _privateConstructorUsedError;
  int get paidDate => throw _privateConstructorUsedError;
  int get expiredDate => throw _privateConstructorUsedError;
  SubscriptionPlans get plans => throw _privateConstructorUsedError;
  PaidStatus get paidStatus => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserSubscriptionCopyWith<UserSubscription> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSubscriptionCopyWith<$Res> {
  factory $UserSubscriptionCopyWith(
          UserSubscription value, $Res Function(UserSubscription) then) =
      _$UserSubscriptionCopyWithImpl<$Res, UserSubscription>;
  @useResult
  $Res call(
      {String id,
      String paymentIntentClientSecret,
      int paidDate,
      int expiredDate,
      SubscriptionPlans plans,
      PaidStatus paidStatus});

  $SubscriptionPlansCopyWith<$Res> get plans;
}

/// @nodoc
class _$UserSubscriptionCopyWithImpl<$Res, $Val extends UserSubscription>
    implements $UserSubscriptionCopyWith<$Res> {
  _$UserSubscriptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? paymentIntentClientSecret = null,
    Object? paidDate = null,
    Object? expiredDate = null,
    Object? plans = null,
    Object? paidStatus = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      paymentIntentClientSecret: null == paymentIntentClientSecret
          ? _value.paymentIntentClientSecret
          : paymentIntentClientSecret // ignore: cast_nullable_to_non_nullable
              as String,
      paidDate: null == paidDate
          ? _value.paidDate
          : paidDate // ignore: cast_nullable_to_non_nullable
              as int,
      expiredDate: null == expiredDate
          ? _value.expiredDate
          : expiredDate // ignore: cast_nullable_to_non_nullable
              as int,
      plans: null == plans
          ? _value.plans
          : plans // ignore: cast_nullable_to_non_nullable
              as SubscriptionPlans,
      paidStatus: null == paidStatus
          ? _value.paidStatus
          : paidStatus // ignore: cast_nullable_to_non_nullable
              as PaidStatus,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SubscriptionPlansCopyWith<$Res> get plans {
    return $SubscriptionPlansCopyWith<$Res>(_value.plans, (value) {
      return _then(_value.copyWith(plans: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserSubscriptionImplCopyWith<$Res>
    implements $UserSubscriptionCopyWith<$Res> {
  factory _$$UserSubscriptionImplCopyWith(_$UserSubscriptionImpl value,
          $Res Function(_$UserSubscriptionImpl) then) =
      __$$UserSubscriptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String paymentIntentClientSecret,
      int paidDate,
      int expiredDate,
      SubscriptionPlans plans,
      PaidStatus paidStatus});

  @override
  $SubscriptionPlansCopyWith<$Res> get plans;
}

/// @nodoc
class __$$UserSubscriptionImplCopyWithImpl<$Res>
    extends _$UserSubscriptionCopyWithImpl<$Res, _$UserSubscriptionImpl>
    implements _$$UserSubscriptionImplCopyWith<$Res> {
  __$$UserSubscriptionImplCopyWithImpl(_$UserSubscriptionImpl _value,
      $Res Function(_$UserSubscriptionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? paymentIntentClientSecret = null,
    Object? paidDate = null,
    Object? expiredDate = null,
    Object? plans = null,
    Object? paidStatus = null,
  }) {
    return _then(_$UserSubscriptionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      paymentIntentClientSecret: null == paymentIntentClientSecret
          ? _value.paymentIntentClientSecret
          : paymentIntentClientSecret // ignore: cast_nullable_to_non_nullable
              as String,
      paidDate: null == paidDate
          ? _value.paidDate
          : paidDate // ignore: cast_nullable_to_non_nullable
              as int,
      expiredDate: null == expiredDate
          ? _value.expiredDate
          : expiredDate // ignore: cast_nullable_to_non_nullable
              as int,
      plans: null == plans
          ? _value.plans
          : plans // ignore: cast_nullable_to_non_nullable
              as SubscriptionPlans,
      paidStatus: null == paidStatus
          ? _value.paidStatus
          : paidStatus // ignore: cast_nullable_to_non_nullable
              as PaidStatus,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$UserSubscriptionImpl
    with DiagnosticableTreeMixin
    implements _UserSubscription {
  const _$UserSubscriptionImpl(
      {required this.id,
      required this.paymentIntentClientSecret,
      required this.paidDate,
      required this.expiredDate,
      required this.plans,
      this.paidStatus = PaidStatus.pending});

  factory _$UserSubscriptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSubscriptionImplFromJson(json);

  @override
  final String id;
  @override
  final String paymentIntentClientSecret;
  @override
  final int paidDate;
  @override
  final int expiredDate;
  @override
  final SubscriptionPlans plans;
  @override
  @JsonKey()
  final PaidStatus paidStatus;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'UserSubscription(id: $id, paymentIntentClientSecret: $paymentIntentClientSecret, paidDate: $paidDate, expiredDate: $expiredDate, plans: $plans, paidStatus: $paidStatus)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'UserSubscription'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty(
          'paymentIntentClientSecret', paymentIntentClientSecret))
      ..add(DiagnosticsProperty('paidDate', paidDate))
      ..add(DiagnosticsProperty('expiredDate', expiredDate))
      ..add(DiagnosticsProperty('plans', plans))
      ..add(DiagnosticsProperty('paidStatus', paidStatus));
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSubscriptionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.paymentIntentClientSecret,
                    paymentIntentClientSecret) ||
                other.paymentIntentClientSecret == paymentIntentClientSecret) &&
            (identical(other.paidDate, paidDate) ||
                other.paidDate == paidDate) &&
            (identical(other.expiredDate, expiredDate) ||
                other.expiredDate == expiredDate) &&
            (identical(other.plans, plans) || other.plans == plans) &&
            (identical(other.paidStatus, paidStatus) ||
                other.paidStatus == paidStatus));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, paymentIntentClientSecret,
      paidDate, expiredDate, plans, paidStatus);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSubscriptionImplCopyWith<_$UserSubscriptionImpl> get copyWith =>
      __$$UserSubscriptionImplCopyWithImpl<_$UserSubscriptionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSubscriptionImplToJson(
      this,
    );
  }
}

abstract class _UserSubscription implements UserSubscription {
  const factory _UserSubscription(
      {required final String id,
      required final String paymentIntentClientSecret,
      required final int paidDate,
      required final int expiredDate,
      required final SubscriptionPlans plans,
      final PaidStatus paidStatus}) = _$UserSubscriptionImpl;

  factory _UserSubscription.fromJson(Map<String, dynamic> json) =
      _$UserSubscriptionImpl.fromJson;

  @override
  String get id;
  @override
  String get paymentIntentClientSecret;
  @override
  int get paidDate;
  @override
  int get expiredDate;
  @override
  SubscriptionPlans get plans;
  @override
  PaidStatus get paidStatus;
  @override
  @JsonKey(ignore: true)
  _$$UserSubscriptionImplCopyWith<_$UserSubscriptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
