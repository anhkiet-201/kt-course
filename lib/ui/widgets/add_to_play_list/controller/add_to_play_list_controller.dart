// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/play_list/play_list.dart';
import 'package:kt_course/global/api/api_controller_provider.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'add_to_play_list_controller.g.dart';

class AddToPlayListController = _AddToPlayListControllerBase
    with _$AddToPlayListController;

abstract class _AddToPlayListControllerBase extends BaseController
    with
        Store,
        ApiControllerProvider,
        PlayerControllerProvider,
        AuthControllerProvider,
        ApiRepositoryProvider {
  final String songId;

  _AddToPlayListControllerBase(this.songId);

  @computed
  List<PlayList> get _playlist {
    final parsed = apiController.playList.toList();
    if (authController.user != null && !parsed.map((e) => e.name).contains(authController.user?.uuid)) {
      parsed.insert(
          0,
          PlayList.create(
            name: authController.user!.uuid,
            ownerId: authController.user!.uuid,
          ));
    }
    return parsed;
  }

  @computed
  List<PlayList> get addedList => _playlist
      .where((element) =>
          element.songs.contains(songId))
      .toList();

  @computed
  List<PlayList> get notAddedList => _playlist
      .where((element) =>
          !element.songs.contains(songId))
      .toList();

  @readonly
  ObservableSet<String> _loadingList = ObservableSet();

  @readonly
  bool _isLoading = false;

  @action
  Future<void> select(PlayList playList) async {
    _loadingList.add(playList.id);
    try {
      await apiRepository.addSongToPlaylist(
          songId: songId,
          playlist: playList);
    } catch (error) {
      log.e(error);
      nav.showSnackBar(error: error);
    }
    _loadingList.remove(playList.id);
  }

  @action
  Future<void> remove(PlayList playList) async {
    _loadingList.add(playList.id);
    try {
      await apiRepository.removeSongFromPlaylist(
        songId: songId,
        playlist: playList,
      );
    } catch (error) {
      log.e(error);
      nav.showSnackBar(error: error);
    }
    _loadingList.remove(playList.id);
  }

  @override
  FutureOr onDispose() {}
}
