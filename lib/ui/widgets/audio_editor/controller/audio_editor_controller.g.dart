// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audio_editor_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AudioEditorController on _AudioEditorControllerBase, Store {
  Computed<bool>? _$isAudioLoadingComputed;

  @override
  bool get isAudioLoading =>
      (_$isAudioLoadingComputed ??= Computed<bool>(() => super.isAudioLoading,
              name: '_AudioEditorControllerBase.isAudioLoading'))
          .value;

  late final _$_isLoadingAtom =
      Atom(name: '_AudioEditorControllerBase._isLoading', context: context);

  bool get isLoading {
    _$_isLoadingAtom.reportRead();
    return super._isLoading;
  }

  @override
  bool get _isLoading => isLoading;

  @override
  set _isLoading(bool value) {
    _$_isLoadingAtom.reportWrite(value, super._isLoading, () {
      super._isLoading = value;
    });
  }

  late final _$_rangeValuesAtom =
      Atom(name: '_AudioEditorControllerBase._rangeValues', context: context);

  RangeValues get rangeValues {
    _$_rangeValuesAtom.reportRead();
    return super._rangeValues;
  }

  @override
  RangeValues get _rangeValues => rangeValues;

  bool __rangeValuesIsInitialized = false;

  @override
  set _rangeValues(RangeValues value) {
    _$_rangeValuesAtom.reportWrite(
        value, __rangeValuesIsInitialized ? super._rangeValues : null, () {
      super._rangeValues = value;
      __rangeValuesIsInitialized = true;
    });
  }

  late final _$_positionAtom =
      Atom(name: '_AudioEditorControllerBase._position', context: context);

  Duration get position {
    _$_positionAtom.reportRead();
    return super._position;
  }

  @override
  Duration get _position => position;

  @override
  set _position(Duration value) {
    _$_positionAtom.reportWrite(value, super._position, () {
      super._position = value;
    });
  }

  late final _$_isAudioLoadingAtom = Atom(
      name: '_AudioEditorControllerBase._isAudioLoading', context: context);

  @override
  bool get _isAudioLoading {
    _$_isAudioLoadingAtom.reportRead();
    return super._isAudioLoading;
  }

  @override
  set _isAudioLoading(bool value) {
    _$_isAudioLoadingAtom.reportWrite(value, super._isAudioLoading, () {
      super._isAudioLoading = value;
    });
  }

  late final _$_isPlayingAtom =
      Atom(name: '_AudioEditorControllerBase._isPlaying', context: context);

  bool get isPlaying {
    _$_isPlayingAtom.reportRead();
    return super._isPlaying;
  }

  @override
  bool get _isPlaying => isPlaying;

  @override
  set _isPlaying(bool value) {
    _$_isPlayingAtom.reportWrite(value, super._isPlaying, () {
      super._isPlaying = value;
    });
  }

  late final _$_initializeAsyncAction =
      AsyncAction('_AudioEditorControllerBase._initialize', context: context);

  @override
  Future<void> _initialize(AudioEditSource source) {
    return _$_initializeAsyncAction.run(() => super._initialize(source));
  }

  late final _$playAsyncAction =
      AsyncAction('_AudioEditorControllerBase.play', context: context);

  @override
  Future<void> play() {
    return _$playAsyncAction.run(() => super.play());
  }

  late final _$stopAsyncAction =
      AsyncAction('_AudioEditorControllerBase.stop', context: context);

  @override
  Future<void> stop() {
    return _$stopAsyncAction.run(() => super.stop());
  }

  late final _$_AudioEditorControllerBaseActionController =
      ActionController(name: '_AudioEditorControllerBase', context: context);

  @override
  void onChanged(RangeValues rangeValues) {
    final _$actionInfo = _$_AudioEditorControllerBaseActionController
        .startAction(name: '_AudioEditorControllerBase.onChanged');
    try {
      return super.onChanged(rangeValues);
    } finally {
      _$_AudioEditorControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isAudioLoading: ${isAudioLoading}
    ''';
  }
}
