// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/extensions/duration_extensions.dart';
import 'package:kt_course/core/model/playable/playable_list.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/mobile_ads/ads_type/ads_type.dart';
import 'package:kt_course/global/mobile_ads/controller/mobile_ads_controller.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'playlist_details_controller.g.dart';

class PlaylistDetailsController = _PlaylistDetailsControllerBase
    with _$PlaylistDetailsController;

abstract class _PlaylistDetailsControllerBase extends BaseController
    with Store, PlayerControllerProvider, AuthControllerProvider {
  final PlayableList playableList;

  String get totalDuration {
    final total = playableList.song.map((e) => e.song.duration).reduce((value, element) => value + element);
    return Duration(milliseconds: total).toHms;
  }

  ReactionDisposer? _autoOpenPlayerPage;

  bool _adsShowedBefore = false;

  _PlaylistDetailsControllerBase({required this.playableList}) {
    if (!authController.isPremium && _adsShowedBefore) {
       MobileAdsController.instance.loadAd(type: RewardedType());
       _adsShowedBefore = true;
    }
    _autoOpenPlayerPage = reaction((p0) => playerController.hasPlayer, (p0) {
      if (p0) {
        nav.pop();
        nav.toMusicPlayer();
      }
    });
  }

  play({int index = 0}) {
    playerController.playWithSource(
      playableList: playableList,
      startIndex: index,
    );
  }

  @override
  FutureOr onDispose() {
    _autoOpenPlayerPage?.call();
  }
}
