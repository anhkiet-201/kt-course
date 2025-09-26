// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PlayerController on _PlayerControllerBase, Store {
  Computed<NativeSong?>? _$currentPlayComputed;

  @override
  NativeSong? get currentPlay =>
      (_$currentPlayComputed ??= Computed<NativeSong?>(() => super.currentPlay,
              name: '_PlayerControllerBase.currentPlay'))
          .value;
  Computed<bool>? _$hasNextComputed;

  @override
  bool get hasNext => (_$hasNextComputed ??= Computed<bool>(() => super.hasNext,
          name: '_PlayerControllerBase.hasNext'))
      .value;
  Computed<bool>? _$hasPreviousComputed;

  @override
  bool get hasPrevious =>
      (_$hasPreviousComputed ??= Computed<bool>(() => super.hasPrevious,
              name: '_PlayerControllerBase.hasPrevious'))
          .value;
  Computed<bool>? _$hasPlayerComputed;

  @override
  bool get hasPlayer =>
      (_$hasPlayerComputed ??= Computed<bool>(() => super.hasPlayer,
              name: '_PlayerControllerBase.hasPlayer'))
          .value;
  Computed<PlayState>? _$playStateComputed;

  @override
  PlayState get playState =>
      (_$playStateComputed ??= Computed<PlayState>(() => super.playState,
              name: '_PlayerControllerBase.playState'))
          .value;

  late final _$_positionAtom =
      Atom(name: '_PlayerControllerBase._position', context: context);

  int get position {
    _$_positionAtom.reportRead();
    return super._position;
  }

  @override
  int get _position => position;

  @override
  set _position(int value) {
    _$_positionAtom.reportWrite(value, super._position, () {
      super._position = value;
    });
  }

  late final _$_playingAtom =
      Atom(name: '_PlayerControllerBase._playing', context: context);

  @override
  bool get _playing {
    _$_playingAtom.reportRead();
    return super._playing;
  }

  @override
  set _playing(bool value) {
    _$_playingAtom.reportWrite(value, super._playing, () {
      super._playing = value;
    });
  }

  late final _$playerPageIsOpenAtom =
      Atom(name: '_PlayerControllerBase.playerPageIsOpen', context: context);

  @override
  bool get playerPageIsOpen {
    _$playerPageIsOpenAtom.reportRead();
    return super.playerPageIsOpen;
  }

  @override
  set playerPageIsOpen(bool value) {
    _$playerPageIsOpenAtom.reportWrite(value, super.playerPageIsOpen, () {
      super.playerPageIsOpen = value;
    });
  }

  late final _$_durationAtom =
      Atom(name: '_PlayerControllerBase._duration', context: context);

  int get duration {
    _$_durationAtom.reportRead();
    return super._duration;
  }

  @override
  int get _duration => duration;

  @override
  set _duration(int value) {
    _$_durationAtom.reportWrite(value, super._duration, () {
      super._duration = value;
    });
  }

  late final _$_currentIndexAudioAtom =
      Atom(name: '_PlayerControllerBase._currentIndexAudio', context: context);

  int? get currentIndexAudio {
    _$_currentIndexAudioAtom.reportRead();
    return super._currentIndexAudio;
  }

  @override
  int? get _currentIndexAudio => currentIndexAudio;

  @override
  set _currentIndexAudio(int? value) {
    _$_currentIndexAudioAtom.reportWrite(value, super._currentIndexAudio, () {
      super._currentIndexAudio = value;
    });
  }

  late final _$_loopModeAtom =
      Atom(name: '_PlayerControllerBase._loopMode', context: context);

  LoopMode get loopMode {
    _$_loopModeAtom.reportRead();
    return super._loopMode;
  }

  @override
  LoopMode get _loopMode => loopMode;

  bool __loopModeIsInitialized = false;

  @override
  set _loopMode(LoopMode value) {
    _$_loopModeAtom.reportWrite(
        value, __loopModeIsInitialized ? super._loopMode : null, () {
      super._loopMode = value;
      __loopModeIsInitialized = true;
    });
  }

  late final _$_isShuffleAtom =
      Atom(name: '_PlayerControllerBase._isShuffle', context: context);

  bool get isShuffle {
    _$_isShuffleAtom.reportRead();
    return super._isShuffle;
  }

  @override
  bool get _isShuffle => isShuffle;

  bool __isShuffleIsInitialized = false;

  @override
  set _isShuffle(bool value) {
    _$_isShuffleAtom.reportWrite(
        value, __isShuffleIsInitialized ? super._isShuffle : null, () {
      super._isShuffle = value;
      __isShuffleIsInitialized = true;
    });
  }

  late final _$_playingStateAtom =
      Atom(name: '_PlayerControllerBase._playingState', context: context);

  @override
  ProcessingState get _playingState {
    _$_playingStateAtom.reportRead();
    return super._playingState;
  }

  @override
  set _playingState(ProcessingState value) {
    _$_playingStateAtom.reportWrite(value, super._playingState, () {
      super._playingState = value;
    });
  }

  late final _$_sessionIdAtom =
      Atom(name: '_PlayerControllerBase._sessionId', context: context);

  int? get sessionId {
    _$_sessionIdAtom.reportRead();
    return super._sessionId;
  }

  @override
  int? get _sessionId => sessionId;

  @override
  set _sessionId(int? value) {
    _$_sessionIdAtom.reportWrite(value, super._sessionId, () {
      super._sessionId = value;
    });
  }

  late final _$_playableListAtom =
      Atom(name: '_PlayerControllerBase._playableList', context: context);

  PlayableList? get playableList {
    _$_playableListAtom.reportRead();
    return super._playableList;
  }

  @override
  PlayableList? get _playableList => playableList;

  @override
  set _playableList(PlayableList? value) {
    _$_playableListAtom.reportWrite(value, super._playableList, () {
      super._playableList = value;
    });
  }

  late final _$_PlayerControllerBaseActionController =
      ActionController(name: '_PlayerControllerBase', context: context);

  @override
  dynamic _playerEventListen() {
    final _$actionInfo = _$_PlayerControllerBaseActionController.startAction(
        name: '_PlayerControllerBase._playerEventListen');
    try {
      return super._playerEventListen();
    } finally {
      _$_PlayerControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
playerPageIsOpen: ${playerPageIsOpen},
currentPlay: ${currentPlay},
hasNext: ${hasNext},
hasPrevious: ${hasPrevious},
hasPlayer: ${hasPlayer},
playState: ${playState}
    ''';
  }
}
