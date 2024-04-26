// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PlayerController on _PlayerControllerBase, Store {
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

  late final _$_hasNextAtom =
      Atom(name: '_PlayerControllerBase._hasNext', context: context);

  bool get hasNext {
    _$_hasNextAtom.reportRead();
    return super._hasNext;
  }

  @override
  bool get _hasNext => hasNext;

  bool __hasNextIsInitialized = false;

  @override
  set _hasNext(bool value) {
    _$_hasNextAtom
        .reportWrite(value, __hasNextIsInitialized ? super._hasNext : null, () {
      super._hasNext = value;
      __hasNextIsInitialized = true;
    });
  }

  late final _$_hasPreviousAtom =
      Atom(name: '_PlayerControllerBase._hasPrevious', context: context);

  bool get hasPrevious {
    _$_hasPreviousAtom.reportRead();
    return super._hasPrevious;
  }

  @override
  bool get _hasPrevious => hasPrevious;

  bool __hasPreviousIsInitialized = false;

  @override
  set _hasPrevious(bool value) {
    _$_hasPreviousAtom.reportWrite(
        value, __hasPreviousIsInitialized ? super._hasPrevious : null, () {
      super._hasPrevious = value;
      __hasPreviousIsInitialized = true;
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

  late final _$_playlistIdAtom =
      Atom(name: '_PlayerControllerBase._playlistId', context: context);

  int? get playlistId {
    _$_playlistIdAtom.reportRead();
    return super._playlistId;
  }

  @override
  int? get _playlistId => playlistId;

  @override
  set _playlistId(int? value) {
    _$_playlistIdAtom.reportWrite(value, super._playlistId, () {
      super._playlistId = value;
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
hasPlayer: ${hasPlayer},
playState: ${playState}
    ''';
  }
}
