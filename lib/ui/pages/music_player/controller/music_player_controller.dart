// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/constants.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:share_plus/share_plus.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'music_player_controller.g.dart';

class MusicPlayerController = _MusicPlayerControllerBase
    with _$MusicPlayerController;

abstract class _MusicPlayerControllerBase extends BaseController
    with Store, PlayerControllerProvider {
  @readonly
  int _playPosition = 0;

  bool _isSeeking = false;

  _MusicPlayerControllerBase() {
    _initialize();
  }

  ReactionDisposer? _autoPopDisposer;
  ReactionDisposer? _seekingEventDisposer;

  @action
  Future<void> _initialize() async {
    playerController.playerPageIsOpen = true;
    _autoPopDisposer = reaction((p0) => playerController.hasPlayer, (p0) {
      if (!p0) {
        log.i('Exit player page if no player');
        nav.pop();
      }
    });
    _seekingEventDisposer =
        reaction((p0) => playerController.position, (position) {
      if (!_isSeeking) {
        _playPosition = position;
      }
    });
  }

  onStartSeek(double value) {
    _isSeeking = true;
  }

  onSeeking(double value) {
    _playPosition = value.toInt();
  }

  onEndSeek(double value) {
    playerController.seekTo(duration: Duration(milliseconds: value.toInt()));
    _isSeeking = false;
  }

  share() {
    final songId = playerController.currentPlay?.song.id ?? '';
    if (songId.isEmpty) return;
    Share.shareUri(Uri.parse(Constants.songDeepLinks + songId));
  }

  @override
  FutureOr onDispose() {
    playerController.playerPageIsOpen = false;
    _autoPopDisposer?.call();
    _seekingEventDisposer?.call();
  }
}
