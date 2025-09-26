// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sentiment_profile_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SentimentProfileData _$SentimentProfileDataFromJson(Map<String, dynamic> json) {
  return _SentimentProfileData.fromJson(json);
}

/// @nodoc
mixin _$SentimentProfileData {
  String get profileId => throw _privateConstructorUsedError;
  SentimentProfileType get type => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SentimentProfileDataCopyWith<SentimentProfileData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SentimentProfileDataCopyWith<$Res> {
  factory $SentimentProfileDataCopyWith(SentimentProfileData value,
          $Res Function(SentimentProfileData) then) =
      _$SentimentProfileDataCopyWithImpl<$Res, SentimentProfileData>;
  @useResult
  $Res call({String profileId, SentimentProfileType type});
}

/// @nodoc
class _$SentimentProfileDataCopyWithImpl<$Res,
        $Val extends SentimentProfileData>
    implements $SentimentProfileDataCopyWith<$Res> {
  _$SentimentProfileDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileId = null,
    Object? type = null,
  }) {
    return _then(_value.copyWith(
      profileId: null == profileId
          ? _value.profileId
          : profileId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as SentimentProfileType,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SentimentProfileDataImplCopyWith<$Res>
    implements $SentimentProfileDataCopyWith<$Res> {
  factory _$$SentimentProfileDataImplCopyWith(_$SentimentProfileDataImpl value,
          $Res Function(_$SentimentProfileDataImpl) then) =
      __$$SentimentProfileDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String profileId, SentimentProfileType type});
}

/// @nodoc
class __$$SentimentProfileDataImplCopyWithImpl<$Res>
    extends _$SentimentProfileDataCopyWithImpl<$Res, _$SentimentProfileDataImpl>
    implements _$$SentimentProfileDataImplCopyWith<$Res> {
  __$$SentimentProfileDataImplCopyWithImpl(_$SentimentProfileDataImpl _value,
      $Res Function(_$SentimentProfileDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileId = null,
    Object? type = null,
  }) {
    return _then(_$SentimentProfileDataImpl(
      profileId: null == profileId
          ? _value.profileId
          : profileId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as SentimentProfileType,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SentimentProfileDataImpl
    with DiagnosticableTreeMixin
    implements _SentimentProfileData {
  const _$SentimentProfileDataImpl(
      {required this.profileId, this.type = SentimentProfileType.user});

  factory _$SentimentProfileDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SentimentProfileDataImplFromJson(json);

  @override
  final String profileId;
  @override
  @JsonKey()
  final SentimentProfileType type;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SentimentProfileData(profileId: $profileId, type: $type)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SentimentProfileData'))
      ..add(DiagnosticsProperty('profileId', profileId))
      ..add(DiagnosticsProperty('type', type));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SentimentProfileDataImpl &&
            (identical(other.profileId, profileId) ||
                other.profileId == profileId) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, profileId, type);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SentimentProfileDataImplCopyWith<_$SentimentProfileDataImpl>
      get copyWith =>
          __$$SentimentProfileDataImplCopyWithImpl<_$SentimentProfileDataImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SentimentProfileDataImplToJson(
      this,
    );
  }
}

abstract class _SentimentProfileData implements SentimentProfileData {
  const factory _SentimentProfileData(
      {required final String profileId,
      final SentimentProfileType type}) = _$SentimentProfileDataImpl;

  factory _SentimentProfileData.fromJson(Map<String, dynamic> json) =
      _$SentimentProfileDataImpl.fromJson;

  @override
  String get profileId;
  @override
  SentimentProfileType get type;
  @override
  @JsonKey(ignore: true)
  _$$SentimentProfileDataImplCopyWith<_$SentimentProfileDataImpl>
      get copyWith => throw _privateConstructorUsedError;
}
