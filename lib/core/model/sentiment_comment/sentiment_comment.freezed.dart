// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sentiment_comment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SentimentComment _$SentimentCommentFromJson(Map<String, dynamic> json) {
  return _SentimentComment.fromJson(json);
}

/// @nodoc
mixin _$SentimentComment {
  String get id => throw _privateConstructorUsedError;
  SentimentProfileData get profile => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  @JsonKey(name: 'meta_data')
  SentimentMetaData get metaData => throw _privateConstructorUsedError;
  @JsonKey(name: 'reply_comment')
  String? get replyCommentId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SentimentCommentCopyWith<SentimentComment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SentimentCommentCopyWith<$Res> {
  factory $SentimentCommentCopyWith(
          SentimentComment value, $Res Function(SentimentComment) then) =
      _$SentimentCommentCopyWithImpl<$Res, SentimentComment>;
  @useResult
  $Res call(
      {String id,
      SentimentProfileData profile,
      String content,
      @JsonKey(name: 'meta_data') SentimentMetaData metaData,
      @JsonKey(name: 'reply_comment') String? replyCommentId});

  $SentimentProfileDataCopyWith<$Res> get profile;
  $SentimentMetaDataCopyWith<$Res> get metaData;
}

/// @nodoc
class _$SentimentCommentCopyWithImpl<$Res, $Val extends SentimentComment>
    implements $SentimentCommentCopyWith<$Res> {
  _$SentimentCommentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? profile = null,
    Object? content = null,
    Object? metaData = null,
    Object? replyCommentId = freezed,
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
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      metaData: null == metaData
          ? _value.metaData
          : metaData // ignore: cast_nullable_to_non_nullable
              as SentimentMetaData,
      replyCommentId: freezed == replyCommentId
          ? _value.replyCommentId
          : replyCommentId // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$SentimentCommentImplCopyWith<$Res>
    implements $SentimentCommentCopyWith<$Res> {
  factory _$$SentimentCommentImplCopyWith(_$SentimentCommentImpl value,
          $Res Function(_$SentimentCommentImpl) then) =
      __$$SentimentCommentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      SentimentProfileData profile,
      String content,
      @JsonKey(name: 'meta_data') SentimentMetaData metaData,
      @JsonKey(name: 'reply_comment') String? replyCommentId});

  @override
  $SentimentProfileDataCopyWith<$Res> get profile;
  @override
  $SentimentMetaDataCopyWith<$Res> get metaData;
}

/// @nodoc
class __$$SentimentCommentImplCopyWithImpl<$Res>
    extends _$SentimentCommentCopyWithImpl<$Res, _$SentimentCommentImpl>
    implements _$$SentimentCommentImplCopyWith<$Res> {
  __$$SentimentCommentImplCopyWithImpl(_$SentimentCommentImpl _value,
      $Res Function(_$SentimentCommentImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? profile = null,
    Object? content = null,
    Object? metaData = null,
    Object? replyCommentId = freezed,
  }) {
    return _then(_$SentimentCommentImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      profile: null == profile
          ? _value.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as SentimentProfileData,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      metaData: null == metaData
          ? _value.metaData
          : metaData // ignore: cast_nullable_to_non_nullable
              as SentimentMetaData,
      replyCommentId: freezed == replyCommentId
          ? _value.replyCommentId
          : replyCommentId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SentimentCommentImpl
    with DiagnosticableTreeMixin
    implements _SentimentComment {
  const _$SentimentCommentImpl(
      {required this.id,
      required this.profile,
      required this.content,
      @JsonKey(name: 'meta_data') required this.metaData,
      @JsonKey(name: 'reply_comment') this.replyCommentId});

  factory _$SentimentCommentImpl.fromJson(Map<String, dynamic> json) =>
      _$$SentimentCommentImplFromJson(json);

  @override
  final String id;
  @override
  final SentimentProfileData profile;
  @override
  final String content;
  @override
  @JsonKey(name: 'meta_data')
  final SentimentMetaData metaData;
  @override
  @JsonKey(name: 'reply_comment')
  final String? replyCommentId;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SentimentComment(id: $id, profile: $profile, content: $content, metaData: $metaData, replyCommentId: $replyCommentId)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SentimentComment'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('profile', profile))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('metaData', metaData))
      ..add(DiagnosticsProperty('replyCommentId', replyCommentId));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SentimentCommentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.metaData, metaData) ||
                other.metaData == metaData) &&
            (identical(other.replyCommentId, replyCommentId) ||
                other.replyCommentId == replyCommentId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, profile, content, metaData, replyCommentId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SentimentCommentImplCopyWith<_$SentimentCommentImpl> get copyWith =>
      __$$SentimentCommentImplCopyWithImpl<_$SentimentCommentImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SentimentCommentImplToJson(
      this,
    );
  }
}

abstract class _SentimentComment implements SentimentComment {
  const factory _SentimentComment(
          {required final String id,
          required final SentimentProfileData profile,
          required final String content,
          @JsonKey(name: 'meta_data') required final SentimentMetaData metaData,
          @JsonKey(name: 'reply_comment') final String? replyCommentId}) =
      _$SentimentCommentImpl;

  factory _SentimentComment.fromJson(Map<String, dynamic> json) =
      _$SentimentCommentImpl.fromJson;

  @override
  String get id;
  @override
  SentimentProfileData get profile;
  @override
  String get content;
  @override
  @JsonKey(name: 'meta_data')
  SentimentMetaData get metaData;
  @override
  @JsonKey(name: 'reply_comment')
  String? get replyCommentId;
  @override
  @JsonKey(ignore: true)
  _$$SentimentCommentImplCopyWith<_$SentimentCommentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
