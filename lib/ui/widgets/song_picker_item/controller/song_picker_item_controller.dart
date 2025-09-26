// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'song_picker_item_controller.g.dart';

class SongPickerItemController = _SongPickerItemControllerBase
    with _$SongPickerItemController;

abstract class _SongPickerItemControllerBase extends BaseController with Store {
  final NativeSong nativeSong;
  late final AudioPlayer audioPlayer;

  @readonly
  bool _isPlaying = false;

  @observable
  bool _isLoading = false;

  @computed
  bool get isLoading {
    return _isLoading && !_isPlaying;
  }

  String? songId;

  _SongPickerItemControllerBase({
    required this.nativeSong,
    required this.audioPlayer,
  }) {
    _initialize();
  }

  @action
  _initialize() async {
    audioPlayer.onPlayerStateChanged.listen((event) {
      _isPlaying = (event == PlayerState.playing);
    });
  }

  @action
  Future<void> play() async {
    _isLoading = true;
    songId = nativeSong.song.id;
    if (audioPlayer.source != null) {
      if ((audioPlayer.source as UrlSource).url.startsWith(nativeSong.song.url)) {
        await audioPlayer.seek(Duration.zero);
        audioPlayer.resume();
      } else {
        await stop();
        await audioPlayer.play(UrlSource('${nativeSong.song.url}&token=${nativeSong.song.token}'));
      }
    } else {
      await audioPlayer.play(UrlSource('${nativeSong.song.url}&token=${nativeSong.song.token}'));
    }
    _isLoading = false;
  }

  @action
  Future<void> stop() async {
    songId = null;
    await audioPlayer.stop();
    await audioPlayer.release();
  }

  @override
  FutureOr onDispose() {}
}
