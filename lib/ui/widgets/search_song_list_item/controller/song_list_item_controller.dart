// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'song_list_item_controller.g.dart';

class SongListItemController = _SongListItemControllerBase with _$SongListItemController;

abstract class _SongListItemControllerBase extends BaseController with Store, PlayerControllerProvider, ApiRepositoryProvider {

  final NativeSong nativeSong;

  _SongListItemControllerBase(this.nativeSong);

  @readonly
  bool _isLoading = false;

  @action
  Future<void> play() async {
    if(playerController.currentPlay?.song.id == nativeSong.song.id) {
      nav.toMusicPlayer();
      return;
    }
    try {
      _isLoading = true;
      final data = await apiRepository.createPlayablelistWithSingleSong(song: nativeSong.song);
      playerController.playWithSource(playableList: data);
    } catch(error) {
      log.e(error);
      nav.showSnackBar(error: error);
    }
    _isLoading = false;
  }

  @override
  FutureOr onDispose() { }
}