import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/play_list/play_list.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'library_controller.g.dart';

class LibraryController = _LibraryControllerBase with _$LibraryController;

abstract class _LibraryControllerBase extends BaseController with Store, ApiRepositoryProvider {

  @readonly
  ObservableSet<String> _loadingList = ObservableSet();

  @action
  Future<void> play(PlayList playList) async {
    _loadingList.add(playList.id);
    try {
      final playable = await apiRepository.getPlayableFromPlaylist(playlist: playList);
      nav.toPlaylistDetails(playableList: playable);
      _loadingList.remove(playList.id);
    } catch(error) {
      log.e(error);
      nav.showSnackBar(error: error);
    }
  }

  Future<void> deletePlaylist(PlayList playList) async {
    await nav.pop();
    apiRepository.removelaylist(playList);
  }

  @override
  FutureOr onDispose() {

  }
}