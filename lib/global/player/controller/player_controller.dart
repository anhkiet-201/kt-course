// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:just_audio/just_audio.dart';
// ignore: depend_on_referenced_packages
import 'package:audio_session/audio_session.dart'
    show AudioSession, AudioSessionConfiguration;
import 'package:just_audio_background/just_audio_background.dart';
import 'package:kt_course/core/services/model/native_song/native_song.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/player/base/player_source.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'player_controller.g.dart';

class PlayerController = _PlayerControllerBase with _$PlayerController;

abstract class _PlayerControllerBase extends BaseController
    with Store, AuthControllerProvider {
  final AudioPlayer _player;

  Stream<Duration> get position => _player.positionStream;

  @observable
  bool _playing = false;

  NativeSong? get currentPlay {
    if (!hasPlayer) return null;
    final data =
        _player.audioSource?.sequence[_player.currentIndex!].tag as MediaItem;
    return NativeSong.fromJson(data.extras ?? {});
  }

  Stream<Duration?> get duration => _player.durationStream;

  Stream<int?> get currentIndexAudio => _player.currentIndexStream;

  Stream<LoopMode> get loopMode => _player.loopModeStream;

  Stream<bool> get shuffle => _player.shuffleModeEnabledStream;

  List<AudioSource> get audioSources {
    final data = _player.audioSource;
    if (data == null) return [];
    return (data as ConcatenatingAudioSource).children;
  }

  @observable
  ProcessingState _playingState = ProcessingState.idle;

  @readonly
  late bool _hasNext = _player.hasNext;

  @readonly
  late bool _hasPrevious = _player.hasPrevious;

  @readonly
  int? _sessionId;

  @computed
  bool get hasPlayer => _sessionId != null && audioSources.isNotEmpty;

  @readonly
  int? _playlistId;

  @computed
  PlayState get playState => switch (_playingState) {
        ProcessingState.idle => PlayState.pause,
        ProcessingState.loading => PlayState.loading,
        ProcessingState.buffering => PlayState.loading,
        ProcessingState.ready => _playing ? PlayState.playing : PlayState.pause,
        ProcessingState.completed => PlayState.finish,
      };

  final sources = ConcatenatingAudioSource(children: []);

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
    currentIndexAudio.listen((event) {
      _hasNext = _player.hasNext;
      _hasPrevious = _player.hasPrevious;
    });
  }

  Future<void> _setSource() async {
    await _player.setAudioSource(sources);
  }

  Future<void> addSource(
      {bool clear = true, required PlayerSource playerSource}) async {
    if (clear) {
      await _player.stop();
      await sources.clear();
      _playlistId = playerSource.id;
      await replay();
    }
    await sources.addAll(playerSource.source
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
  }

  replay() async {
    await _player.seek(Duration.zero, index: 0);
  }

  pause() async {
    await _player.pause();
  }

  seekTo({required Duration duration}) {
    _player.seek(duration);
  }

  next() {
    _player.seekToNext();
  }

  previous() {
    _player.seekToPrevious();
  }

  playWithSource({required PlayerSource playerSource}) async {
    await addSource(playerSource: playerSource);
    await play();
  }

  setShuffle(bool shuffle) {
    _player.setShuffleModeEnabled(shuffle);
  }

  @override
  FutureOr onDispose() {
    _player.dispose();
  }
}

enum PlayState {
  loading,
  playing,
  pause,
  finish;
}
