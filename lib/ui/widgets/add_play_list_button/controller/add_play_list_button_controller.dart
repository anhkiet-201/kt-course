// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:kt_course/global/api/api_controller_provider.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'add_play_list_button_controller.g.dart';

class AddPlayListButtonController = _AddPlayListButtonControllerBase
    with _$AddPlayListButtonController;

abstract class _AddPlayListButtonControllerBase extends BaseController
    with Store, ApiControllerProvider, PlayerControllerProvider {
  final String? _songId;

  _AddPlayListButtonControllerBase(this._songId);

  @readonly
  bool _isLoading = false;

  @computed
  bool get isExistsInPlaylist {
    final songId = _songId ?? playerController.currentPlay?.song.id;
    if (songId == null) {
      return false;
    }
    return apiController.playList
        .any((element) => element.songs.contains(songId));
  }

  @override
  FutureOr onDispose() {}
}
