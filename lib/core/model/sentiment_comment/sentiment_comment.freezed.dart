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
  @JsonKey(name: 'total_reaction')
  int get totalReaction => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_replay')
  int get totalReply => throw _privateConstructorUsedError;
  @JsonKey(name: 'reply_comments')
  List<SentimentComment>? get replyComments =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'reactions')
  List<SentimentReaction>? get reactions => throw _privateConstructorUsedError;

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
      @JsonKey(name: 'total_reaction') int totalReaction,
      @JsonKey(name: 'total_replay') int totalReply,
      @JsonKey(name: 'reply_comments') List<SentimentComment>? replyComments,
      @JsonKey(name: 'reactions') List<SentimentReaction>? reactions});

  $SentimentProfileDataCopyWith<$Res> get profile;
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
    Object? totalReaction = null,
    Object? totalReply = null,
    Object? replyComments = freezed,
    Object? reactions = freezed,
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
      totalReaction: null == totalReaction
          ? _value.totalReaction
          : totalReaction // ignore: cast_nullable_to_non_nullable
              as int,
      totalReply: null == totalReply
          ? _value.totalReply
          : totalReply // ignore: cast_nullable_to_non_nullable
              as int,
      replyComments: freezed == replyComments
          ? _value.replyComments
          : replyComments // ignore: cast_nullable_to_non_nullable
              as List<SentimentComment>?,
      reactions: freezed == reactions
          ? _value.reactions
          : reactions // ignore: cast_nullable_to_non_nullable
              as List<SentimentReaction>?,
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
      @JsonKey(name: 'total_reaction') int totalReaction,
      @JsonKey(name: 'total_replay') int totalReply,
      @JsonKey(name: 'reply_comments') List<SentimentComment>? replyComments,
      @JsonKey(name: 'reactions') List<SentimentReaction>? reactions});

  @override
  $SentimentProfileDataCopyWith<$Res> get profile;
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
    Object? totalReaction = null,
    Object? totalReply = null,
    Object? replyComments = freezed,
    Object? reactions = freezed,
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
      totalReaction: null == totalReaction
          ? _value.totalReaction
          : totalReaction // ignore: cast_nullable_to_non_nullable
              as int,
      totalReply: null == totalReply
          ? _value.totalReply
          : totalReply // ignore: cast_nullable_to_non_nullable
              as int,
      replyComments: freezed == replyComments
          ? _value._replyComments
          : replyComments // ignore: cast_nullable_to_non_nullable
              as List<SentimentComment>?,
      reactions: freezed == reactions
          ? _value._reactions
          : reactions // ignore: cast_nullable_to_non_nullable
              as List<SentimentReaction>?,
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
      @JsonKey(name: 'total_reaction') this.totalReaction = 0,
      @JsonKey(name: 'total_replay') this.totalReply = 0,
      @JsonKey(name: 'reply_comments')
      final List<SentimentComment>? replyComments,
      @JsonKey(name: 'reactions') final List<SentimentReaction>? reactions})
      : _replyComments = replyComments,
        _reactions = reactions;

  factory _$SentimentCommentImpl.fromJson(Map<String, dynamic> json) =>
      _$$SentimentCommentImplFromJson(json);

  @override
  final String id;
  @override
  final SentimentProfileData profile;
  @override
  final String content;
  @override
  @JsonKey(name: 'total_reaction')
  final int totalReaction;
  @override
  @JsonKey(name: 'total_replay')
  final int totalReply;
  final List<SentimentComment>? _replyComments;
  @override
  @JsonKey(name: 'reply_comments')
  List<SentimentComment>? get replyComments {
    final value = _replyComments;
    if (value == null) return null;
    if (_replyComments is EqualUnmodifiableListView) return _replyComments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<SentimentReaction>? _reactions;
  @override
  @JsonKey(name: 'reactions')
  List<SentimentReaction>? get reactions {
    final value = _reactions;
    if (value == null) return null;
    if (_reactions is EqualUnmodifiableListView) return _reactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SentimentComment(id: $id, profile: $profile, content: $content, totalReaction: $totalReaction, totalReply: $totalReply, replyComments: $replyComments, reactions: $reactions)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SentimentComment'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('profile', profile))
      ..add(DiagnosticsProperty('content', content))
      ..add(DiagnosticsProperty('totalReaction', totalReaction))
      ..add(DiagnosticsProperty('totalReply', totalReply))
      ..add(DiagnosticsProperty('replyComments', replyComments))
      ..add(DiagnosticsProperty('reactions', reactions));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SentimentCommentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.totalReaction, totalReaction) ||
                other.totalReaction == totalReaction) &&
            (identical(other.totalReply, totalReply) ||
                other.totalReply == totalReply) &&
            const DeepCollectionEquality()
                .equals(other._replyComments, _replyComments) &&
            const DeepCollectionEquality()
                .equals(other._reactions, _reactions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      profile,
      content,
      totalReaction,
      totalReply,
      const DeepCollectionEquality().hash(_replyComments),
      const DeepCollectionEquality().hash(_reactions));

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
      @JsonKey(name: 'total_reaction') final int totalReaction,
      @JsonKey(name: 'total_replay') final int totalReply,
      @JsonKey(name: 'reply_comments')
      final List<SentimentComment>? replyComments,
      @JsonKey(name: 'reactions')
      final List<SentimentReaction>? reactions}) = _$SentimentCommentImpl;

  factory _SentimentComment.fromJson(Map<String, dynamic> json) =
      _$SentimentCommentImpl.fromJson;

  @override
  String get id;
  @override
  SentimentProfileData get profile;
  @override
  String get content;
  @override
  @JsonKey(name: 'total_reaction')
  int get totalReaction;
  @override
  @JsonKey(name: 'total_replay')
  int get totalReply;
  @override
  @JsonKey(name: 'reply_comments')
  List<SentimentComment>? get replyComments;
  @override
  @JsonKey(name: 'reactions')
  List<SentimentReaction>? get reactions;
  @override
  @JsonKey(ignore: true)
  _$$SentimentCommentImplCopyWith<_$SentimentCommentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
