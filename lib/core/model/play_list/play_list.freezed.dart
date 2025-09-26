// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'play_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlayList _$PlayListFromJson(Map<String, dynamic> json) {
  return _PlayList.fromJson(json);
}

/// @nodoc
mixin _$PlayList {
  String? get avatarPlaylist => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get listenCount => throw _privateConstructorUsedError;
  int get reactionCount => throw _privateConstructorUsedError;
  List<String> get songs => throw _privateConstructorUsedError;
  PlayListExtraData get extraData => throw _privateConstructorUsedError;
  bool get isPublic => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlayListCopyWith<PlayList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlayListCopyWith<$Res> {
  factory $PlayListCopyWith(PlayList value, $Res Function(PlayList) then) =
      _$PlayListCopyWithImpl<$Res, PlayList>;
  @useResult
  $Res call(
      {String? avatarPlaylist,
      String? description,
      String id,
      String name,
      int listenCount,
      int reactionCount,
      List<String> songs,
      PlayListExtraData extraData,
      bool isPublic});

  $PlayListExtraDataCopyWith<$Res> get extraData;
}

/// @nodoc
class _$PlayListCopyWithImpl<$Res, $Val extends PlayList>
    implements $PlayListCopyWith<$Res> {
  _$PlayListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? avatarPlaylist = freezed,
    Object? description = freezed,
    Object? id = null,
    Object? name = null,
    Object? listenCount = null,
    Object? reactionCount = null,
    Object? songs = null,
    Object? extraData = null,
    Object? isPublic = null,
  }) {
    return _then(_value.copyWith(
      avatarPlaylist: freezed == avatarPlaylist
          ? _value.avatarPlaylist
          : avatarPlaylist // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      listenCount: null == listenCount
          ? _value.listenCount
          : listenCount // ignore: cast_nullable_to_non_nullable
              as int,
      reactionCount: null == reactionCount
          ? _value.reactionCount
          : reactionCount // ignore: cast_nullable_to_non_nullable
              as int,
      songs: null == songs
          ? _value.songs
          : songs // ignore: cast_nullable_to_non_nullable
              as List<String>,
      extraData: null == extraData
          ? _value.extraData
          : extraData // ignore: cast_nullable_to_non_nullable
              as PlayListExtraData,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PlayListExtraDataCopyWith<$Res> get extraData {
    return $PlayListExtraDataCopyWith<$Res>(_value.extraData, (value) {
      return _then(_value.copyWith(extraData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PlayListImplCopyWith<$Res>
    implements $PlayListCopyWith<$Res> {
  factory _$$PlayListImplCopyWith(
          _$PlayListImpl value, $Res Function(_$PlayListImpl) then) =
      __$$PlayListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? avatarPlaylist,
      String? description,
      String id,
      String name,
      int listenCount,
      int reactionCount,
      List<String> songs,
      PlayListExtraData extraData,
      bool isPublic});

  @override
  $PlayListExtraDataCopyWith<$Res> get extraData;
}

/// @nodoc
class __$$PlayListImplCopyWithImpl<$Res>
    extends _$PlayListCopyWithImpl<$Res, _$PlayListImpl>
    implements _$$PlayListImplCopyWith<$Res> {
  __$$PlayListImplCopyWithImpl(
      _$PlayListImpl _value, $Res Function(_$PlayListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? avatarPlaylist = freezed,
    Object? description = freezed,
    Object? id = null,
    Object? name = null,
    Object? listenCount = null,
    Object? reactionCount = null,
    Object? songs = null,
    Object? extraData = null,
    Object? isPublic = null,
  }) {
    return _then(_$PlayListImpl(
      avatarPlaylist: freezed == avatarPlaylist
          ? _value.avatarPlaylist
          : avatarPlaylist // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      listenCount: null == listenCount
          ? _value.listenCount
          : listenCount // ignore: cast_nullable_to_non_nullable
              as int,
      reactionCount: null == reactionCount
          ? _value.reactionCount
          : reactionCount // ignore: cast_nullable_to_non_nullable
              as int,
      songs: null == songs
          ? _value._songs
          : songs // ignore: cast_nullable_to_non_nullable
              as List<String>,
      extraData: null == extraData
          ? _value.extraData
          : extraData // ignore: cast_nullable_to_non_nullable
              as PlayListExtraData,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$PlayListImpl implements _PlayList {
  const _$PlayListImpl(
      {this.avatarPlaylist,
      this.description,
      required this.id,
      required this.name,
      required this.listenCount,
      required this.reactionCount,
      required final List<String> songs,
      required this.extraData,
      this.isPublic = false})
      : _songs = songs;

  factory _$PlayListImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlayListImplFromJson(json);

  @override
  final String? avatarPlaylist;
  @override
  final String? description;
  @override
  final String id;
  @override
  final String name;
  @override
  final int listenCount;
  @override
  final int reactionCount;
  final List<String> _songs;
  @override
  List<String> get songs {
    if (_songs is EqualUnmodifiableListView) return _songs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_songs);
  }

  @override
  final PlayListExtraData extraData;
  @override
  @JsonKey()
  final bool isPublic;

  @override
  String toString() {
    return 'PlayList(avatarPlaylist: $avatarPlaylist, description: $description, id: $id, name: $name, listenCount: $listenCount, reactionCount: $reactionCount, songs: $songs, extraData: $extraData, isPublic: $isPublic)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayListImpl &&
            (identical(other.avatarPlaylist, avatarPlaylist) ||
                other.avatarPlaylist == avatarPlaylist) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.listenCount, listenCount) ||
                other.listenCount == listenCount) &&
            (identical(other.reactionCount, reactionCount) ||
                other.reactionCount == reactionCount) &&
            const DeepCollectionEquality().equals(other._songs, _songs) &&
            (identical(other.extraData, extraData) ||
                other.extraData == extraData) &&
            (identical(other.isPublic, isPublic) ||
                other.isPublic == isPublic));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      avatarPlaylist,
      description,
      id,
      name,
      listenCount,
      reactionCount,
      const DeepCollectionEquality().hash(_songs),
      extraData,
      isPublic);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayListImplCopyWith<_$PlayListImpl> get copyWith =>
      __$$PlayListImplCopyWithImpl<_$PlayListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlayListImplToJson(
      this,
    );
  }
}

abstract class _PlayList implements PlayList {
  const factory _PlayList(
      {final String? avatarPlaylist,
      final String? description,
      required final String id,
      required final String name,
      required final int listenCount,
      required final int reactionCount,
      required final List<String> songs,
      required final PlayListExtraData extraData,
      final bool isPublic}) = _$PlayListImpl;

  factory _PlayList.fromJson(Map<String, dynamic> json) =
      _$PlayListImpl.fromJson;

  @override
  String? get avatarPlaylist;
  @override
  String? get description;
  @override
  String get id;
  @override
  String get name;
  @override
  int get listenCount;
  @override
  int get reactionCount;
  @override
  List<String> get songs;
  @override
  PlayListExtraData get extraData;
  @override
  bool get isPublic;
  @override
  @JsonKey(ignore: true)
  _$$PlayListImplCopyWith<_$PlayListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
