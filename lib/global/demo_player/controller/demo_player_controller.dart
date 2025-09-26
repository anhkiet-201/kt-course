import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:kt_course/core/model/song/song.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'demo_player_controller.g.dart';

class DemoPlayerController = _DemoPlayerControllerBase
    with _$DemoPlayerController;

abstract class _DemoPlayerControllerBase extends BaseController
    with Store, PlayerControllerProvider {
  final AudioPlayer _audioPlayer = AudioPlayer();

  @readonly
  bool _isPlaying = false;

  @observable
  bool _isLoading = false;

  @computed
  bool get isLoading {
    return _isLoading && !_isPlaying;
  }

  @readonly
  Duration _position = Duration.zero;

  @computed
  int get progress {
    final caculatedDuration = _position.inMilliseconds - (start ?? 0);
    if (caculatedDuration <= 0 || (duration ?? 0) == 0) {
      return 0;
    }
    return ((caculatedDuration / ((end ?? duration!) - (start ?? 0))) * 100)
        .toInt();
  }

  int? start;
  int? end;
  int? duration;

  @readonly
  String? _playId;

  ReactionDisposer? _disposer;

  _DemoPlayerControllerBase() {
    _initialize();
  }

  @action
  _initialize() async {
    _audioPlayer.onPlayerStateChanged.listen((event) {
      _isPlaying = (event == PlayerState.playing);
    });
    _audioPlayer.onPositionChanged.listen((event) {
      _position = event;
    });
    _disposer = reaction((_) => _position, (p0) {
      if (end == null) return;
      if (p0.inMilliseconds >= end!) {
        stop();
      }
    });
  }

  @action
  Future<void> play({required Song song, int? start, int? end, String? playId}) async {
    duration = song.duration;
    this.start = start;
    this.end = end;
    _playId = playId ?? song.id;
    _isLoading = true;
    playerController.pause();
    if (_audioPlayer.source != null) {
      if ((_audioPlayer.source as UrlSource).url.startsWith(song.url)) {
        await _audioPlayer.seek(Duration(milliseconds: start ?? 0));
        _audioPlayer.resume();
      } else {
        await stop();
        await _audioPlayer.play(
          UrlSource('${song.url}&token=${song.token}'),
          position: Duration(milliseconds: start ?? 0),
        );
      }
    } else {
      await _audioPlayer.play(
        UrlSource('${song.url}&token=${song.token}'),
        position: Duration(milliseconds: start ?? 0),
      );
    }
    _isLoading = false;
  }

  @action
  Future<void> stop() async {
    _playId = null;
    _position = Duration.zero;
    if (!_isPlaying) {
      return;
    }
    await _audioPlayer.stop();
    await _audioPlayer.release();
  }

  @override
  FutureOr onDispose() {
    _audioPlayer.dispose();
    _disposer?.call();
  }
}
