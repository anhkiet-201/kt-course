// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  String get email => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get uuid => throw _privateConstructorUsedError;
  int get following => throw _privateConstructorUsedError;
  int get follower => throw _privateConstructorUsedError;
  String? get stripeId => throw _privateConstructorUsedError;
  String? get stripeLink => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  int? get age => throw _privateConstructorUsedError;
  String? get artistId => throw _privateConstructorUsedError;
  Gender? get gender => throw _privateConstructorUsedError;
  UserSubscription? get subscription => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {String email,
      String name,
      String uuid,
      int following,
      int follower,
      String? stripeId,
      String? stripeLink,
      String? avatar,
      String? phone,
      int? age,
      String? artistId,
      Gender? gender,
      UserSubscription? subscription});

  $UserSubscriptionCopyWith<$Res>? get subscription;
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? name = null,
    Object? uuid = null,
    Object? following = null,
    Object? follower = null,
    Object? stripeId = freezed,
    Object? stripeLink = freezed,
    Object? avatar = freezed,
    Object? phone = freezed,
    Object? age = freezed,
    Object? artistId = freezed,
    Object? gender = freezed,
    Object? subscription = freezed,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      uuid: null == uuid
          ? _value.uuid
          : uuid // ignore: cast_nullable_to_non_nullable
              as String,
      following: null == following
          ? _value.following
          : following // ignore: cast_nullable_to_non_nullable
              as int,
      follower: null == follower
          ? _value.follower
          : follower // ignore: cast_nullable_to_non_nullable
              as int,
      stripeId: freezed == stripeId
          ? _value.stripeId
          : stripeId // ignore: cast_nullable_to_non_nullable
              as String?,
      stripeLink: freezed == stripeLink
          ? _value.stripeLink
          : stripeLink // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      age: freezed == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int?,
      artistId: freezed == artistId
          ? _value.artistId
          : artistId // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender?,
      subscription: freezed == subscription
          ? _value.subscription
          : subscription // ignore: cast_nullable_to_non_nullable
              as UserSubscription?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserSubscriptionCopyWith<$Res>? get subscription {
    if (_value.subscription == null) {
      return null;
    }

    return $UserSubscriptionCopyWith<$Res>(_value.subscription!, (value) {
      return _then(_value.copyWith(subscription: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String name,
      String uuid,
      int following,
      int follower,
      String? stripeId,
      String? stripeLink,
      String? avatar,
      String? phone,
      int? age,
      String? artistId,
      Gender? gender,
      UserSubscription? subscription});

  @override
  $UserSubscriptionCopyWith<$Res>? get subscription;
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? name = null,
    Object? uuid = null,
    Object? following = null,
    Object? follower = null,
    Object? stripeId = freezed,
    Object? stripeLink = freezed,
    Object? avatar = freezed,
    Object? phone = freezed,
    Object? age = freezed,
    Object? artistId = freezed,
    Object? gender = freezed,
    Object? subscription = freezed,
  }) {
    return _then(_$UserImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      uuid: null == uuid
          ? _value.uuid
          : uuid // ignore: cast_nullable_to_non_nullable
              as String,
      following: null == following
          ? _value.following
          : following // ignore: cast_nullable_to_non_nullable
              as int,
      follower: null == follower
          ? _value.follower
          : follower // ignore: cast_nullable_to_non_nullable
              as int,
      stripeId: freezed == stripeId
          ? _value.stripeId
          : stripeId // ignore: cast_nullable_to_non_nullable
              as String?,
      stripeLink: freezed == stripeLink
          ? _value.stripeLink
          : stripeLink // ignore: cast_nullable_to_non_nullable
              as String?,
      avatar: freezed == avatar
          ? _value.avatar
          : avatar // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      age: freezed == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int?,
      artistId: freezed == artistId
          ? _value.artistId
          : artistId // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as Gender?,
      subscription: freezed == subscription
          ? _value.subscription
          : subscription // ignore: cast_nullable_to_non_nullable
              as UserSubscription?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$UserImpl with DiagnosticableTreeMixin implements _User {
  const _$UserImpl(
      {required this.email,
      required this.name,
      required this.uuid,
      this.following = 0,
      this.follower = 0,
      this.stripeId,
      this.stripeLink,
      this.avatar,
      this.phone,
      this.age,
      this.artistId,
      this.gender,
      this.subscription});

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  final String email;
  @override
  final String name;
  @override
  final String uuid;
  @override
  @JsonKey()
  final int following;
  @override
  @JsonKey()
  final int follower;
  @override
  final String? stripeId;
  @override
  final String? stripeLink;
  @override
  final String? avatar;
  @override
  final String? phone;
  @override
  final int? age;
  @override
  final String? artistId;
  @override
  final Gender? gender;
  @override
  final UserSubscription? subscription;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'User(email: $email, name: $name, uuid: $uuid, following: $following, follower: $follower, stripeId: $stripeId, stripeLink: $stripeLink, avatar: $avatar, phone: $phone, age: $age, artistId: $artistId, gender: $gender, subscription: $subscription)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'User'))
      ..add(DiagnosticsProperty('email', email))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('uuid', uuid))
      ..add(DiagnosticsProperty('following', following))
      ..add(DiagnosticsProperty('follower', follower))
      ..add(DiagnosticsProperty('stripeId', stripeId))
      ..add(DiagnosticsProperty('stripeLink', stripeLink))
      ..add(DiagnosticsProperty('avatar', avatar))
      ..add(DiagnosticsProperty('phone', phone))
      ..add(DiagnosticsProperty('age', age))
      ..add(DiagnosticsProperty('artistId', artistId))
      ..add(DiagnosticsProperty('gender', gender))
      ..add(DiagnosticsProperty('subscription', subscription));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.uuid, uuid) || other.uuid == uuid) &&
            (identical(other.following, following) ||
                other.following == following) &&
            (identical(other.follower, follower) ||
                other.follower == follower) &&
            (identical(other.stripeId, stripeId) ||
                other.stripeId == stripeId) &&
            (identical(other.stripeLink, stripeLink) ||
                other.stripeLink == stripeLink) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.artistId, artistId) ||
                other.artistId == artistId) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.subscription, subscription) ||
                other.subscription == subscription));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      email,
      name,
      uuid,
      following,
      follower,
      stripeId,
      stripeLink,
      avatar,
      phone,
      age,
      artistId,
      gender,
      subscription);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(
      this,
    );
  }
}

abstract class _User implements User {
  const factory _User(
      {required final String email,
      required final String name,
      required final String uuid,
      final int following,
      final int follower,
      final String? stripeId,
      final String? stripeLink,
      final String? avatar,
      final String? phone,
      final int? age,
      final String? artistId,
      final Gender? gender,
      final UserSubscription? subscription}) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  String get email;
  @override
  String get name;
  @override
  String get uuid;
  @override
  int get following;
  @override
  int get follower;
  @override
  String? get stripeId;
  @override
  String? get stripeLink;
  @override
  String? get avatar;
  @override
  String? get phone;
  @override
  int? get age;
  @override
  String? get artistId;
  @override
  Gender? get gender;
  @override
  UserSubscription? get subscription;
  @override
  @JsonKey(ignore: true)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
