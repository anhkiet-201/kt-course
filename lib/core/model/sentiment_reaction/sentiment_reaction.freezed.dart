// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sentiment_reaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SentimentReaction _$SentimentReactionFromJson(Map<String, dynamic> json) {
  return _SentimentReaction.fromJson(json);
}

/// @nodoc
mixin _$SentimentReaction {
  String get id => throw _privateConstructorUsedError;
  SentimentProfileData get profile => throw _privateConstructorUsedError;
  @JsonKey(name: 'create_at')
  int get createAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  int get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SentimentReactionCopyWith<SentimentReaction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SentimentReactionCopyWith<$Res> {
  factory $SentimentReactionCopyWith(
          SentimentReaction value, $Res Function(SentimentReaction) then) =
      _$SentimentReactionCopyWithImpl<$Res, SentimentReaction>;
  @useResult
  $Res call(
      {String id,
      SentimentProfileData profile,
      @JsonKey(name: 'create_at') int createAt,
      @JsonKey(name: 'updated_at') int updatedAt});

  $SentimentProfileDataCopyWith<$Res> get profile;
}

/// @nodoc
class _$SentimentReactionCopyWithImpl<$Res, $Val extends SentimentReaction>
    implements $SentimentReactionCopyWith<$Res> {
  _$SentimentReactionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? profile = null,
    Object? createAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      profile: null == profile
          ? _value.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as SentimentProfileData,
      createAt: null == createAt
          ? _value.createAt
          : createAt // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SentimentProfileDataCopyWith<$Res> get profile {
    return $SentimentProfileDataCopyWith<$Res>(_value.profile, (value) {
      return _then(_value.copyWith(profile: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SentimentReactionImplCopyWith<$Res>
    implements $SentimentReactionCopyWith<$Res> {
  factory _$$SentimentReactionImplCopyWith(_$SentimentReactionImpl value,
          $Res Function(_$SentimentReactionImpl) then) =
      __$$SentimentReactionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      SentimentProfileData profile,
      @JsonKey(name: 'create_at') int createAt,
      @JsonKey(name: 'updated_at') int updatedAt});

  @override
  $SentimentProfileDataCopyWith<$Res> get profile;
}

/// @nodoc
class __$$SentimentReactionImplCopyWithImpl<$Res>
    extends _$SentimentReactionCopyWithImpl<$Res, _$SentimentReactionImpl>
    implements _$$SentimentReactionImplCopyWith<$Res> {
  __$$SentimentReactionImplCopyWithImpl(_$SentimentReactionImpl _value,
      $Res Function(_$SentimentReactionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? profile = null,
    Object? createAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$SentimentReactionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      profile: null == profile
          ? _value.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as SentimentProfileData,
      createAt: null == createAt
          ? _value.createAt
          : createAt // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SentimentReactionImpl
    with DiagnosticableTreeMixin
    implements _SentimentReaction {
  const _$SentimentReactionImpl(
      {required this.id,
      required this.profile,
      @JsonKey(name: 'create_at') required this.createAt,
      @JsonKey(name: 'updated_at') required this.updatedAt});

  factory _$SentimentReactionImpl.fromJson(Map<String, dynamic> json) =>
      _$$SentimentReactionImplFromJson(json);

  @override
  final String id;
  @override
  final SentimentProfileData profile;
  @override
  @JsonKey(name: 'create_at')
  final int createAt;
  @override
  @JsonKey(name: 'updated_at')
  final int updatedAt;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SentimentReaction(id: $id, profile: $profile, createAt: $createAt, updatedAt: $updatedAt)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SentimentReaction'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('profile', profile))
      ..add(DiagnosticsProperty('createAt', createAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SentimentReactionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.createAt, createAt) ||
                other.createAt == createAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, profile, createAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SentimentReactionImplCopyWith<_$SentimentReactionImpl> get copyWith =>
      __$$SentimentReactionImplCopyWithImpl<_$SentimentReactionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SentimentReactionImplToJson(
      this,
    );
  }
}

abstract class _SentimentReaction implements SentimentReaction {
  const factory _SentimentReaction(
          {required final String id,
          required final SentimentProfileData profile,
          @JsonKey(name: 'create_at') required final int createAt,
          @JsonKey(name: 'updated_at') required final int updatedAt}) =
      _$SentimentReactionImpl;

  factory _SentimentReaction.fromJson(Map<String, dynamic> json) =
      _$SentimentReactionImpl.fromJson;

  @override
  String get id;
  @override
  SentimentProfileData get profile;
  @override
  @JsonKey(name: 'create_at')
  int get createAt;
  @override
  @JsonKey(name: 'updated_at')
  int get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$SentimentReactionImplCopyWith<_$SentimentReactionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
