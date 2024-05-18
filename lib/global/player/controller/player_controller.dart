// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:just_audio/just_audio.dart';
// ignore: depend_on_referenced_packages
import 'package:audio_session/audio_session.dart'
    show AudioSession, AudioSessionConfiguration;
import 'package:just_audio_background/just_audio_background.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/core/model/playable/playable_list.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/demo_player/demo_player_controller_provider.dart';
import 'package:kt_course/global/player/player_repository_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'player_controller.g.dart';

class PlayerController = _PlayerControllerBase with _$PlayerController;

abstract class _PlayerControllerBase extends BaseController
    with
        Store,
        AuthControllerProvider,
        PlayerRepositoryProvider,
        DemoPlayerControllerProvider {
  final AudioPlayer _player;

  @readonly
  int _position = 0;

  @observable
  bool _playing = false;

  @observable
  bool playerPageIsOpen = false;

  @computed
  NativeSong? get currentPlay {
    if (!hasPlayer) return null;
    final data =
        _player.audioSource?.sequence[_currentIndexAudio!].tag as MediaItem;
    return NativeSong.fromJson(data.extras ?? {});
  }

  @readonly
  int _duration = 0;

  @readonly
  int? _currentIndexAudio;

  @readonly
  late LoopMode _loopMode = _player.loopMode;

  @readonly
  late bool _isShuffle = _player.shuffleModeEnabled;

  List<AudioSource> get audioSources {
    final data = _player.audioSource;
    if (data == null) return [];
    return (data as ConcatenatingAudioSource).children;
  }

  @observable
  ProcessingState _playingState = ProcessingState.idle;

  @computed
  bool get hasNext =>
      (_currentIndexAudio ?? 0) < (_playableList?.song.length ?? 0) - 1;

  @computed
  bool get hasPrevious =>
      (_currentIndexAudio ?? 0) != 0 && (_playableList?.song.length ?? 0) > 1;

  @readonly
  int? _sessionId;

  @computed
  bool get hasPlayer => _sessionId != null && audioSources.isNotEmpty;

  @readonly
  PlayableList? _playableList;

  @computed
  PlayState get playState => switch (_playingState) {
        ProcessingState.idle => PlayState.pause,
        ProcessingState.loading => PlayState.loading,
        ProcessingState.buffering => PlayState.loading,
        ProcessingState.ready => _playing ? PlayState.playing : PlayState.pause,
        ProcessingState.completed => PlayState.finish,
      };

  final sources = ConcatenatingAudioSource(children: []);

  Timer? _timer;

  ReactionDisposer? _disposer;

  _PlayerControllerBase() : _player = AudioPlayer() {
    _initialize();
  }

  _initialize() async {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());
    _playerEventListen();
    await _setSource();
  }

  @action
  _playerEventListen() {
    _player.processingStateStream.listen((event) {
      _playingState = event;
    });
    _player.playingStream.listen((event) => _playing = event);
    _player.androidAudioSessionIdStream.listen((event) {
      _sessionId = event;
    });
    _player.currentIndexStream.listen((event) {
      _currentIndexAudio = event;
    });
    _player.positionStream.listen((event) {
      _position = event.inMilliseconds;
    });
    _player.durationStream.listen((event) {
      if (event != null) {
        _duration = event.inMilliseconds;
      }
    });
    _player.loopModeStream.listen((event) {
      _loopMode = event;
    });
    _player.shuffleModeEnabledStream.listen((event) {
      _isShuffle = event;
    });
    _disposer = reaction((p0) => currentPlay != null && _duration > 0, (p0) {
      if (p0) {
        _timer?.cancel();
        _timer = Timer(Duration(milliseconds: _duration ~/ 3), () {
          playerRepository.countingListen(currentPlay!.song);
        });
      }
    });
  }

  Future<void> _setSource() async {
    await _player.setAudioSource(sources);
  }

  Future<void> addSource(
      {bool clear = true, required PlayableList playableList}) async {
    if (clear) {
      await _player.stop();
      await sources.clear();
      _playableList = playableList;
      await replay();
    }
    await sources.addAll(playableList.song
        .map(
          (element) => AudioSource.uri(
            Uri.parse('${element.song.url}&token=${element.song.token}'),
            tag: MediaItem(
              id: element.song.id,
              title: element.song.name,
              artUri: Uri.tryParse(element.song.cover ?? ''),
              displayDescription: element.song.description,
              duration: Duration(
                milliseconds: element.song.duration,
              ),
              artist: element.artist.name,
              extras: element.toJson(),
            ),
          ),
        )
        .toList());
  }

  play() async {
    await _player.play();
    demoPlayerController.stop();
  }

  replay() async {
    await _player.seek(Duration.zero, index: 0);
    play();
  }

  pause() async {
    await _player.pause();
  }

  seekTo({required Duration duration}) {
    _player.seek(duration, index: _currentIndexAudio);
    demoPlayerController.stop();
  }

  next() {
    if (_currentIndexAudio == null ||
        _currentIndexAudio! >= (_playableList?.song.length ?? 0)) {
      return;
    }
    _player.seek(Duration.zero, index: _currentIndexAudio! + 1);
    demoPlayerController.stop();
  }

  previous() {
    if (_currentIndexAudio == null || _currentIndexAudio! <= 0) {
      return;
    }
    _player.seek(Duration.zero, index: _currentIndexAudio! - 1);
    demoPlayerController.stop();
  }

  playWithSource(
      {required PlayableList playableList, int startIndex = 0}) async {
    await addSource(playableList: playableList);
    await _player.seek(Duration.zero, index: startIndex);
    await play();
  }

  setShuffle(bool shuffle) {
    _player.setShuffleModeEnabled(shuffle);
  }

  setLoopMode(LoopMode mode) {
    _player.setLoopMode(mode);
  }

  void reset() {
    _player.stop();
    _player.seek(null);
  }

  @override
  FutureOr onDispose() {
    _player.dispose();
    _disposer?.call();
  }
}

enum PlayState {
  loading,
  playing,
  pause,
  finish;
}
