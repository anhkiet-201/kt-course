// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sentiment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Sentiment _$SentimentFromJson(Map<String, dynamic> json) {
  return _Sentiment.fromJson(json);
}

/// @nodoc
mixin _$Sentiment {
  String get id => throw _privateConstructorUsedError;
  SentimentProfileData get profile => throw _privateConstructorUsedError;
  String? get content => throw _privateConstructorUsedError;
  @JsonKey(name: 'sentiment_media')
  List<SentimentMedia>? get sentimentMedia =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'meta_data')
  SentimentMetaData get metaData => throw _privateConstructorUsedError;
  bool get isPublic => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SentimentCopyWith<Sentiment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SentimentCopyWith<$Res> {
  factory $SentimentCopyWith(Sentiment value, $Res Function(Sentiment) then) =
      _$SentimentCopyWithImpl<$Res, Sentiment>;
  @useResult
  $Res call(
      {String id,
      SentimentProfileData profile,
      String? content,
      @JsonKey(name: 'sentiment_media') List<SentimentMedia>? sentimentMedia,
      @JsonKey(name: 'meta_data') SentimentMetaData metaData,
      bool isPublic});

  $SentimentProfileDataCopyWith<$Res> get profile;
  $SentimentMetaDataCopyWith<$Res> get metaData;
}

/// @nodoc
class _$SentimentCopyWithImpl<$Res, $Val extends Sentiment>
    implements $SentimentCopyWith<$Res> {
  _$SentimentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? profile = null,
    Object? content = freezed,
    Object? sentimentMedia = freezed,
    Object? metaData = null,
    Object? isPublic = null,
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
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      sentimentMedia: freezed == sentimentMedia
          ? _value.sentimentMedia
          : sentimentMedia // ignore: cast_nullable_to_non_nullable
              as List<SentimentMedia>?,
      metaData: null == metaData
          ? _value.metaData
          : metaData // ignore: cast_nullable_to_non_nullable
              as SentimentMetaData,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SentimentProfileDataCopyWith<$Res> get profile {
    return $SentimentProfileDataCopyWith<$Res>(_value.profile, (value) {
      return _then(_value.copyWith(profile: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $SentimentMetaDataCopyWith<$Res> get metaData {
    return $SentimentMetaDataCopyWith<$Res>(_value.metaData, (value) {
      return _then(_value.copyWith(metaData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SentimentImplCopyWith<$Res>
    implements $SentimentCopyWith<$Res> {
  factory _$$SentimentImplCopyWith(
          _$SentimentImpl value, $Res Function(_$SentimentImpl) then) =
      __$$SentimentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      SentimentProfileData profile,
      String? content,
      @JsonKey(name: 'sentiment_media') List<SentimentMedia>? sentimentMedia,
      @JsonKey(name: 'meta_data') SentimentMetaData metaData,
      bool isPublic});

  @override
  $SentimentProfileDataCopyWith<$Res> get profile;
  @override
  $SentimentMetaDataCopyWith<$Res> get metaData;
}

/// @nodoc
class __$$SentimentImplCopyWithImpl<$Res>
    extends _$SentimentCopyWithImpl<$Res, _$SentimentImpl>
    implements _$$SentimentImplCopyWith<$Res> {
  __$$SentimentImplCopyWithImpl(
      _$SentimentImpl _value, $Res Function(_$SentimentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? profile = null,
    Object? content = freezed,
    Object? sentimentMedia = freezed,
    Object? metaData = null,
    Object? isPublic = null,
  }) {
    return _then(_$SentimentImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      profile: null == profile
          ? _value.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as SentimentProfileData,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      sentimentMedia: freezed == sentimentMedia
          ? _value._sentimentMedia
          : sentimentMedia // ignore: cast_nullable_to_non_nullable
              as List<SentimentMedia>?,
      metaData: null == metaData
          ? _value.metaData
          : metaData // ignore: cast_nullable_to_non_nullable
              as SentimentMetaData,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SentimentImpl with DiagnosticableTreeMixin implements _Sentiment {
  const _$SentimentImpl(
      {required this.id,
      required this.profile,
      this.content,
      @JsonKey(name: 'sentiment_media')
      final List<SentimentMedia>? sentimentMedia,
      @JsonKey(name: 'meta_data') required this.metaData,
      this.isPublic = false})
      : _sentimentMedia = sentimentMedia;

  factory _$SentimentImpl.fromJson(Map<String, dynamic> json) =>
      _$$SentimentImplFromJson(json);

  @override
  final String id;
  @override
  final SentimentProfileData profile;
  @override
  final String? content;
  final List<SentimentMedia>? _sentimentMedia;
  @override
  @JsonKey(name: 'sentiment_media')
  List<SentimentMedia>? get sentimentMedia {
    final value = _sentimentMedia;
    if (value == null) return null;
    if (_sentimentMedia is EqualUnmodifiableListView) return _sentimentMedia;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'meta_data')
  final SentimentMetaData metaData;
  @override
  @JsonKey()
  final bool isPublic;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'Sentiment(id: $id, profile: $profile, content: $content, sentimentMedia: $sentimentMedia, metaData: $metaData, isPublic: $isPublic)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'Sentiment'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('profile', profile))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('sentimentMedia', sentimentMedia))
      ..add(DiagnosticsProperty('metaData', metaData))
      ..add(DiagnosticsProperty('isPublic', isPublic));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SentimentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality()
                .equals(other._sentimentMedia, _sentimentMedia) &&
            (identical(other.metaData, metaData) ||
                other.metaData == metaData) &&
            (identical(other.isPublic, isPublic) ||
                other.isPublic == isPublic));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, profile, content,
      const DeepCollectionEquality().hash(_sentimentMedia), metaData, isPublic);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SentimentImplCopyWith<_$SentimentImpl> get copyWith =>
      __$$SentimentImplCopyWithImpl<_$SentimentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SentimentImplToJson(
      this,
    );
  }
}

abstract class _Sentiment implements Sentiment {
  const factory _Sentiment(
      {required final String id,
      required final SentimentProfileData profile,
      final String? content,
      @JsonKey(name: 'sentiment_media')
      final List<SentimentMedia>? sentimentMedia,
      @JsonKey(name: 'meta_data') required final SentimentMetaData metaData,
      final bool isPublic}) = _$SentimentImpl;

  factory _Sentiment.fromJson(Map<String, dynamic> json) =
      _$SentimentImpl.fromJson;

  @override
  String get id;
  @override
  SentimentProfileData get profile;
  @override
  String? get content;
  @override
  @JsonKey(name: 'sentiment_media')
  List<SentimentMedia>? get sentimentMedia;
  @override
  @JsonKey(name: 'meta_data')
  SentimentMetaData get metaData;
  @override
  bool get isPublic;
  @override
  @JsonKey(ignore: true)
  _$$SentimentImplCopyWith<_$SentimentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
