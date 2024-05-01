// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/extensions/duration_extensions.dart';
import 'package:kt_course/core/model/playable/playable_list.dart';
import 'package:kt_course/global/player/base/player_source.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'playlist_details_controller.g.dart';

class PlaylistDetailsController = _PlaylistDetailsControllerBase
    with _$PlaylistDetailsController;

abstract class _PlaylistDetailsControllerBase extends BaseController
    with Store, PlayerControllerProvider {
  final PlayableList playableList;

  String get totalDuration {
    final total = playableList.song.map((e) => e.song.duration).reduce((value, element) => value + element);
    return Duration(milliseconds: total).toHms;
  }

  @readonly
  late Playlist _playlist;

  ReactionDisposer? _autoOpenPlayerPage;

  _PlaylistDetailsControllerBase({required this.playableList})
      : _playlist = Playlist(
        source: playableList.song
      ) {
        _autoOpenPlayerPage = reaction((p0) => playerController.hasPlayer, (p0) {
          if(p0) {
            nav.pop();
            nav.toMusicPlayer();
          }
        });
      }

  play() {
    playerController.playWithSource(
      playableList: playableList,
    );
  }

  @override
  FutureOr onDispose() {
    _autoOpenPlayerPage?.call();
  }
}
