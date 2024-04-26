// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subscription_plans.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubscriptionPlans _$SubscriptionPlansFromJson(Map<String, dynamic> json) {
  return _SubscriptionPlans.fromJson(json);
}

/// @nodoc
mixin _$SubscriptionPlans {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  int get availabilityTime => throw _privateConstructorUsedError;
  List<String> get descriptions => throw _privateConstructorUsedError;
  PlanType get type => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SubscriptionPlansCopyWith<SubscriptionPlans> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubscriptionPlansCopyWith<$Res> {
  factory $SubscriptionPlansCopyWith(
          SubscriptionPlans value, $Res Function(SubscriptionPlans) then) =
      _$SubscriptionPlansCopyWithImpl<$Res, SubscriptionPlans>;
  @useResult
  $Res call(
      {String id,
      String name,
      int price,
      String currency,
      int availabilityTime,
      List<String> descriptions,
      PlanType type});
}

/// @nodoc
class _$SubscriptionPlansCopyWithImpl<$Res, $Val extends SubscriptionPlans>
    implements $SubscriptionPlansCopyWith<$Res> {
  _$SubscriptionPlansCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? price = null,
    Object? currency = null,
    Object? availabilityTime = null,
    Object? descriptions = null,
    Object? type = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      availabilityTime: null == availabilityTime
          ? _value.availabilityTime
          : availabilityTime // ignore: cast_nullable_to_non_nullable
              as int,
      descriptions: null == descriptions
          ? _value.descriptions
          : descriptions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PlanType,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubscriptionPlansImplCopyWith<$Res>
    implements $SubscriptionPlansCopyWith<$Res> {
  factory _$$SubscriptionPlansImplCopyWith(_$SubscriptionPlansImpl value,
          $Res Function(_$SubscriptionPlansImpl) then) =
      __$$SubscriptionPlansImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      int price,
      String currency,
      int availabilityTime,
      List<String> descriptions,
      PlanType type});
}

/// @nodoc
class __$$SubscriptionPlansImplCopyWithImpl<$Res>
    extends _$SubscriptionPlansCopyWithImpl<$Res, _$SubscriptionPlansImpl>
    implements _$$SubscriptionPlansImplCopyWith<$Res> {
  __$$SubscriptionPlansImplCopyWithImpl(_$SubscriptionPlansImpl _value,
      $Res Function(_$SubscriptionPlansImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? price = null,
    Object? currency = null,
    Object? availabilityTime = null,
    Object? descriptions = null,
    Object? type = null,
  }) {
    return _then(_$SubscriptionPlansImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      availabilityTime: null == availabilityTime
          ? _value.availabilityTime
          : availabilityTime // ignore: cast_nullable_to_non_nullable
              as int,
      descriptions: null == descriptions
          ? _value._descriptions
          : descriptions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PlanType,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SubscriptionPlansImpl
    with DiagnosticableTreeMixin
    implements _SubscriptionPlans {
  const _$SubscriptionPlansImpl(
      {required this.id,
      required this.name,
      required this.price,
      this.currency = 'vnd',
      this.availabilityTime = 1,
      required final List<String> descriptions,
      required this.type})
      : _descriptions = descriptions;

  factory _$SubscriptionPlansImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubscriptionPlansImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final int price;
  @override
  @JsonKey()
  final String currency;
  @override
  @JsonKey()
  final int availabilityTime;
  final List<String> _descriptions;
  @override
  List<String> get descriptions {
    if (_descriptions is EqualUnmodifiableListView) return _descriptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_descriptions);
  }

  @override
  final PlanType type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SubscriptionPlans(id: $id, name: $name, price: $price, currency: $currency, availabilityTime: $availabilityTime, descriptions: $descriptions, type: $type)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SubscriptionPlans'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('price', price))
      ..add(DiagnosticsProperty('currency', currency))
      ..add(DiagnosticsProperty('availabilityTime', availabilityTime))
      ..add(DiagnosticsProperty('descriptions', descriptions))
      ..add(DiagnosticsProperty('type', type));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubscriptionPlansImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.availabilityTime, availabilityTime) ||
                other.availabilityTime == availabilityTime) &&
            const DeepCollectionEquality()
                .equals(other._descriptions, _descriptions) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      price,
      currency,
      availabilityTime,
      const DeepCollectionEquality().hash(_descriptions),
      type);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubscriptionPlansImplCopyWith<_$SubscriptionPlansImpl> get copyWith =>
      __$$SubscriptionPlansImplCopyWithImpl<_$SubscriptionPlansImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubscriptionPlansImplToJson(
      this,
    );
  }
}

abstract class _SubscriptionPlans implements SubscriptionPlans {
  const factory _SubscriptionPlans(
      {required final String id,
      required final String name,
      required final int price,
      final String currency,
      final int availabilityTime,
      required final List<String> descriptions,
      required final PlanType type}) = _$SubscriptionPlansImpl;

  factory _SubscriptionPlans.fromJson(Map<String, dynamic> json) =
      _$SubscriptionPlansImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  int get price;
  @override
  String get currency;
  @override
  int get availabilityTime;
  @override
  List<String> get descriptions;
  @override
  PlanType get type;
  @override
  @JsonKey(ignore: true)
  _$$SubscriptionPlansImplCopyWith<_$SubscriptionPlansImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
