// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pay_intent.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PayIntent _$PayIntentFromJson(Map<String, dynamic> json) {
  return _PayIntent.fromJson(json);
}

/// @nodoc
mixin _$PayIntent {
  String get id => throw _privateConstructorUsedError;
  num get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'client_secret')
  String get clientSecret => throw _privateConstructorUsedError;
  @JsonKey(name: 'customer')
  String get stripeId => throw _privateConstructorUsedError;
  PayStatus get status => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  int get created => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PayIntentCopyWith<PayIntent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PayIntentCopyWith<$Res> {
  factory $PayIntentCopyWith(PayIntent value, $Res Function(PayIntent) then) =
      _$PayIntentCopyWithImpl<$Res, PayIntent>;
  @useResult
  $Res call(
      {String id,
      num amount,
      @JsonKey(name: 'client_secret') String clientSecret,
      @JsonKey(name: 'customer') String stripeId,
      PayStatus status,
      String description,
      int created});
}

/// @nodoc
class _$PayIntentCopyWithImpl<$Res, $Val extends PayIntent>
    implements $PayIntentCopyWith<$Res> {
  _$PayIntentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? clientSecret = null,
    Object? stripeId = null,
    Object? status = null,
    Object? description = null,
    Object? created = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as num,
      clientSecret: null == clientSecret
          ? _value.clientSecret
          : clientSecret // ignore: cast_nullable_to_non_nullable
              as String,
      stripeId: null == stripeId
          ? _value.stripeId
          : stripeId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as PayStatus,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      created: null == created
          ? _value.created
          : created // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PayIntentImplCopyWith<$Res>
    implements $PayIntentCopyWith<$Res> {
  factory _$$PayIntentImplCopyWith(
          _$PayIntentImpl value, $Res Function(_$PayIntentImpl) then) =
      __$$PayIntentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      num amount,
      @JsonKey(name: 'client_secret') String clientSecret,
      @JsonKey(name: 'customer') String stripeId,
      PayStatus status,
      String description,
      int created});
}

/// @nodoc
class __$$PayIntentImplCopyWithImpl<$Res>
    extends _$PayIntentCopyWithImpl<$Res, _$PayIntentImpl>
    implements _$$PayIntentImplCopyWith<$Res> {
  __$$PayIntentImplCopyWithImpl(
      _$PayIntentImpl _value, $Res Function(_$PayIntentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? clientSecret = null,
    Object? stripeId = null,
    Object? status = null,
    Object? description = null,
    Object? created = null,
  }) {
    return _then(_$PayIntentImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as num,
      clientSecret: null == clientSecret
          ? _value.clientSecret
          : clientSecret // ignore: cast_nullable_to_non_nullable
              as String,
      stripeId: null == stripeId
          ? _value.stripeId
          : stripeId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as PayStatus,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      created: null == created
          ? _value.created
          : created // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$PayIntentImpl with DiagnosticableTreeMixin implements _PayIntent {
  const _$PayIntentImpl(
      {required this.id,
      required this.amount,
      @JsonKey(name: 'client_secret') required this.clientSecret,
      @JsonKey(name: 'customer') required this.stripeId,
      this.status = PayStatus.requiresPaymentMethod,
      required this.description,
      required this.created});

  factory _$PayIntentImpl.fromJson(Map<String, dynamic> json) =>
      _$$PayIntentImplFromJson(json);

  @override
  final String id;
  @override
  final num amount;
  @override
  @JsonKey(name: 'client_secret')
  final String clientSecret;
  @override
  @JsonKey(name: 'customer')
  final String stripeId;
  @override
  @JsonKey()
  final PayStatus status;
  @override
  final String description;
  @override
  final int created;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'PayIntent(id: $id, amount: $amount, clientSecret: $clientSecret, stripeId: $stripeId, status: $status, description: $description, created: $created)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'PayIntent'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('amount', amount))
      ..add(DiagnosticsProperty('clientSecret', clientSecret))
      ..add(DiagnosticsProperty('stripeId', stripeId))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('description', description))
      ..add(DiagnosticsProperty('created', created));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PayIntentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.clientSecret, clientSecret) ||
                other.clientSecret == clientSecret) &&
            (identical(other.stripeId, stripeId) ||
                other.stripeId == stripeId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.created, created) || other.created == created));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, amount, clientSecret,
      stripeId, status, description, created);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PayIntentImplCopyWith<_$PayIntentImpl> get copyWith =>
      __$$PayIntentImplCopyWithImpl<_$PayIntentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PayIntentImplToJson(
      this,
    );
  }
}

abstract class _PayIntent implements PayIntent {
  const factory _PayIntent(
      {required final String id,
      required final num amount,
      @JsonKey(name: 'client_secret') required final String clientSecret,
      @JsonKey(name: 'customer') required final String stripeId,
      final PayStatus status,
      required final String description,
      required final int created}) = _$PayIntentImpl;

  factory _PayIntent.fromJson(Map<String, dynamic> json) =
      _$PayIntentImpl.fromJson;

  @override
  String get id;
  @override
  num get amount;
  @override
  @JsonKey(name: 'client_secret')
  String get clientSecret;
  @override
  @JsonKey(name: 'customer')
  String get stripeId;
  @override
  PayStatus get status;
  @override
  String get description;
  @override
  int get created;
  @override
  @JsonKey(ignore: true)
  _$$PayIntentImplCopyWith<_$PayIntentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
