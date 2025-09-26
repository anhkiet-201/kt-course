// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sentiment_meta_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SentimentMetaData _$SentimentMetaDataFromJson(Map<String, dynamic> json) {
  return _SentimentMetaData.fromJson(json);
}

/// @nodoc
mixin _$SentimentMetaData {
  @JsonKey(name: 'created_at')
  int get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  int get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_reaction')
  int get totalReaction => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_comment')
  int get totalComment => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SentimentMetaDataCopyWith<SentimentMetaData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SentimentMetaDataCopyWith<$Res> {
  factory $SentimentMetaDataCopyWith(
          SentimentMetaData value, $Res Function(SentimentMetaData) then) =
      _$SentimentMetaDataCopyWithImpl<$Res, SentimentMetaData>;
  @useResult
  $Res call(
      {@JsonKey(name: 'created_at') int createdAt,
      @JsonKey(name: 'updated_at') int updatedAt,
      @JsonKey(name: 'total_reaction') int totalReaction,
      @JsonKey(name: 'total_comment') int totalComment});
}

/// @nodoc
class _$SentimentMetaDataCopyWithImpl<$Res, $Val extends SentimentMetaData>
    implements $SentimentMetaDataCopyWith<$Res> {
  _$SentimentMetaDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? totalReaction = null,
    Object? totalComment = null,
  }) {
    return _then(_value.copyWith(
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as int,
      totalReaction: null == totalReaction
          ? _value.totalReaction
          : totalReaction // ignore: cast_nullable_to_non_nullable
              as int,
      totalComment: null == totalComment
          ? _value.totalComment
          : totalComment // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SentimentMetaDataImplCopyWith<$Res>
    implements $SentimentMetaDataCopyWith<$Res> {
  factory _$$SentimentMetaDataImplCopyWith(_$SentimentMetaDataImpl value,
          $Res Function(_$SentimentMetaDataImpl) then) =
      __$$SentimentMetaDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'created_at') int createdAt,
      @JsonKey(name: 'updated_at') int updatedAt,
      @JsonKey(name: 'total_reaction') int totalReaction,
      @JsonKey(name: 'total_comment') int totalComment});
}

/// @nodoc
class __$$SentimentMetaDataImplCopyWithImpl<$Res>
    extends _$SentimentMetaDataCopyWithImpl<$Res, _$SentimentMetaDataImpl>
    implements _$$SentimentMetaDataImplCopyWith<$Res> {
  __$$SentimentMetaDataImplCopyWithImpl(_$SentimentMetaDataImpl _value,
      $Res Function(_$SentimentMetaDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? totalReaction = null,
    Object? totalComment = null,
  }) {
    return _then(_$SentimentMetaDataImpl(
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as int,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as int,
      totalReaction: null == totalReaction
          ? _value.totalReaction
          : totalReaction // ignore: cast_nullable_to_non_nullable
              as int,
      totalComment: null == totalComment
          ? _value.totalComment
          : totalComment // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SentimentMetaDataImpl
    with DiagnosticableTreeMixin
    implements _SentimentMetaData {
  const _$SentimentMetaDataImpl(
      {@JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt,
      @JsonKey(name: 'total_reaction') this.totalReaction = 0,
      @JsonKey(name: 'total_comment') this.totalComment = 0});

  factory _$SentimentMetaDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SentimentMetaDataImplFromJson(json);

  @override
  @JsonKey(name: 'created_at')
  final int createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final int updatedAt;
  @override
  @JsonKey(name: 'total_reaction')
  final int totalReaction;
  @override
  @JsonKey(name: 'total_comment')
  final int totalComment;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SentimentMetaData(createdAt: $createdAt, updatedAt: $updatedAt, totalReaction: $totalReaction, totalComment: $totalComment)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SentimentMetaData'))
      ..add(DiagnosticsProperty('createdAt', createdAt))
      ..add(DiagnosticsProperty('updatedAt', updatedAt))
      ..add(DiagnosticsProperty('totalReaction', totalReaction))
      ..add(DiagnosticsProperty('totalComment', totalComment));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SentimentMetaDataImpl &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.totalReaction, totalReaction) ||
                other.totalReaction == totalReaction) &&
            (identical(other.totalComment, totalComment) ||
                other.totalComment == totalComment));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, createdAt, updatedAt, totalReaction, totalComment);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SentimentMetaDataImplCopyWith<_$SentimentMetaDataImpl> get copyWith =>
      __$$SentimentMetaDataImplCopyWithImpl<_$SentimentMetaDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SentimentMetaDataImplToJson(
      this,
    );
  }
}

abstract class _SentimentMetaData implements SentimentMetaData {
  const factory _SentimentMetaData(
          {@JsonKey(name: 'created_at') required final int createdAt,
          @JsonKey(name: 'updated_at') required final int updatedAt,
          @JsonKey(name: 'total_reaction') final int totalReaction,
          @JsonKey(name: 'total_comment') final int totalComment}) =
      _$SentimentMetaDataImpl;

  factory _SentimentMetaData.fromJson(Map<String, dynamic> json) =
      _$SentimentMetaDataImpl.fromJson;

  @override
  @JsonKey(name: 'created_at')
  int get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  int get updatedAt;
  @override
  @JsonKey(name: 'total_reaction')
  int get totalReaction;
  @override
  @JsonKey(name: 'total_comment')
  int get totalComment;
  @override
  @JsonKey(ignore: true)
  _$$SentimentMetaDataImplCopyWith<_$SentimentMetaDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
