// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'demo_player_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$DemoPlayerController on _DemoPlayerControllerBase, Store {
  Computed<bool>? _$isLoadingComputed;

  @override
  bool get isLoading =>
      (_$isLoadingComputed ??= Computed<bool>(() => super.isLoading,
              name: '_DemoPlayerControllerBase.isLoading'))
          .value;
  Computed<int>? _$progressComputed;

  @override
  int get progress =>
      (_$progressComputed ??= Computed<int>(() => super.progress,
              name: '_DemoPlayerControllerBase.progress'))
          .value;

  late final _$_isPlayingAtom =
      Atom(name: '_DemoPlayerControllerBase._isPlaying', context: context);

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

  late final _$_isLoadingAtom =
      Atom(name: '_DemoPlayerControllerBase._isLoading', context: context);

  @override
  bool get _isLoading {
    _$_isLoadingAtom.reportRead();
    return super._isLoading;
  }

  @override
  set _isLoading(bool value) {
    _$_isLoadingAtom.reportWrite(value, super._isLoading, () {
      super._isLoading = value;
    });
  }

  late final _$_positionAtom =
      Atom(name: '_DemoPlayerControllerBase._position', context: context);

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

  late final _$_playIdAtom =
      Atom(name: '_DemoPlayerControllerBase._playId', context: context);

  String? get playId {
    _$_playIdAtom.reportRead();
    return super._playId;
  }

  @override
  String? get _playId => playId;

  @override
  set _playId(String? value) {
    _$_playIdAtom.reportWrite(value, super._playId, () {
      super._playId = value;
    });
  }

  late final _$_initializeAsyncAction =
      AsyncAction('_DemoPlayerControllerBase._initialize', context: context);

  @override
  Future _initialize() {
    return _$_initializeAsyncAction.run(() => super._initialize());
  }

  late final _$playAsyncAction =
      AsyncAction('_DemoPlayerControllerBase.play', context: context);

  @override
  Future<void> play(
      {required Song song, int? start, int? end, String? playId}) {
    return _$playAsyncAction.run(
        () => super.play(song: song, start: start, end: end, playId: playId));
  }

  late final _$stopAsyncAction =
      AsyncAction('_DemoPlayerControllerBase.stop', context: context);

  @override
  Future<void> stop() {
    return _$stopAsyncAction.run(() => super.stop());
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
progress: ${progress}
    ''';
  }
}
