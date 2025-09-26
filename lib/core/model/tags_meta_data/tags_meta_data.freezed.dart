// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tags_meta_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TagsMetaData _$TagsMetaDataFromJson(Map<String, dynamic> json) {
  return _TagsMetaData.fromJson(json);
}

/// @nodoc
mixin _$TagsMetaData {
  String get name => throw _privateConstructorUsedError;
  int get lastUpdate => throw _privateConstructorUsedError;
  int get numberOfUses => throw _privateConstructorUsedError;
  int get publicDate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TagsMetaDataCopyWith<TagsMetaData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagsMetaDataCopyWith<$Res> {
  factory $TagsMetaDataCopyWith(
          TagsMetaData value, $Res Function(TagsMetaData) then) =
      _$TagsMetaDataCopyWithImpl<$Res, TagsMetaData>;
  @useResult
  $Res call({String name, int lastUpdate, int numberOfUses, int publicDate});
}

/// @nodoc
class _$TagsMetaDataCopyWithImpl<$Res, $Val extends TagsMetaData>
    implements $TagsMetaDataCopyWith<$Res> {
  _$TagsMetaDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? lastUpdate = null,
    Object? numberOfUses = null,
    Object? publicDate = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdate: null == lastUpdate
          ? _value.lastUpdate
          : lastUpdate // ignore: cast_nullable_to_non_nullable
              as int,
      numberOfUses: null == numberOfUses
          ? _value.numberOfUses
          : numberOfUses // ignore: cast_nullable_to_non_nullable
              as int,
      publicDate: null == publicDate
          ? _value.publicDate
          : publicDate // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TagsMetaDataImplCopyWith<$Res>
    implements $TagsMetaDataCopyWith<$Res> {
  factory _$$TagsMetaDataImplCopyWith(
          _$TagsMetaDataImpl value, $Res Function(_$TagsMetaDataImpl) then) =
      __$$TagsMetaDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, int lastUpdate, int numberOfUses, int publicDate});
}

/// @nodoc
class __$$TagsMetaDataImplCopyWithImpl<$Res>
    extends _$TagsMetaDataCopyWithImpl<$Res, _$TagsMetaDataImpl>
    implements _$$TagsMetaDataImplCopyWith<$Res> {
  __$$TagsMetaDataImplCopyWithImpl(
      _$TagsMetaDataImpl _value, $Res Function(_$TagsMetaDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? lastUpdate = null,
    Object? numberOfUses = null,
    Object? publicDate = null,
  }) {
    return _then(_$TagsMetaDataImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdate: null == lastUpdate
          ? _value.lastUpdate
          : lastUpdate // ignore: cast_nullable_to_non_nullable
              as int,
      numberOfUses: null == numberOfUses
          ? _value.numberOfUses
          : numberOfUses // ignore: cast_nullable_to_non_nullable
              as int,
      publicDate: null == publicDate
          ? _value.publicDate
          : publicDate // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$TagsMetaDataImpl with DiagnosticableTreeMixin implements _TagsMetaData {
  const _$TagsMetaDataImpl(
      {required this.name,
      required this.lastUpdate,
      required this.numberOfUses,
      required this.publicDate});

  factory _$TagsMetaDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagsMetaDataImplFromJson(json);

  @override
  final String name;
  @override
  final int lastUpdate;
  @override
  final int numberOfUses;
  @override
  final int publicDate;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TagsMetaData(name: $name, lastUpdate: $lastUpdate, numberOfUses: $numberOfUses, publicDate: $publicDate)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TagsMetaData'))
      ..add(DiagnosticsProperty('name', name))
      ..add(DiagnosticsProperty('lastUpdate', lastUpdate))
      ..add(DiagnosticsProperty('numberOfUses', numberOfUses))
      ..add(DiagnosticsProperty('publicDate', publicDate));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagsMetaDataImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.lastUpdate, lastUpdate) ||
                other.lastUpdate == lastUpdate) &&
            (identical(other.numberOfUses, numberOfUses) ||
                other.numberOfUses == numberOfUses) &&
            (identical(other.publicDate, publicDate) ||
                other.publicDate == publicDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, lastUpdate, numberOfUses, publicDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TagsMetaDataImplCopyWith<_$TagsMetaDataImpl> get copyWith =>
      __$$TagsMetaDataImplCopyWithImpl<_$TagsMetaDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TagsMetaDataImplToJson(
      this,
    );
  }
}

abstract class _TagsMetaData implements TagsMetaData {
  const factory _TagsMetaData(
      {required final String name,
      required final int lastUpdate,
      required final int numberOfUses,
      required final int publicDate}) = _$TagsMetaDataImpl;

  factory _TagsMetaData.fromJson(Map<String, dynamic> json) =
      _$TagsMetaDataImpl.fromJson;

  @override
  String get name;
  @override
  int get lastUpdate;
  @override
  int get numberOfUses;
  @override
  int get publicDate;
  @override
  @JsonKey(ignore: true)
  _$$TagsMetaDataImplCopyWith<_$TagsMetaDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
