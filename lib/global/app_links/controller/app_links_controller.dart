// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
import 'package:rxdart/rxdart.dart';
part 'app_links_controller.g.dart';

class AppLinksController = _AppLinksControllerBase with _$AppLinksController;

abstract class _AppLinksControllerBase extends BaseController
    with Store, ApiRepositoryProvider {
  late final AppLinks _appLinks;

  Future<bool> get isNormalLaunch async {
    return (await _appLinks.getInitialAppLinkString()) == null;
  }

  _AppLinksControllerBase() {
    _appLinks = AppLinks();
  }

  execute() {
    _appLinks.allUriLinkStream
        .debounceTime(const Duration(milliseconds: 500))
        .listen((event) => _listen(event.queryParameters));
  }

  void _listen(Map<String, dynamic> parameters) async {
    final mode = parameters['mode'] ?? '';
    final linksDefine = <String, Function>{
      'resetPassword': () {
        nav.toResetPassword(
            oobCode: parameters['oobCode'] ?? '',
            apiKey: parameters['apiKey'] ?? '',
            lang: parameters['lang']);
      },
      'openProfile': () {
        final uid = parameters['uid'];
        if (uid == null) return;
        nav.toProfile(profile: UserProfileByUID(uid: uid));
      },
      'openSong': () async {
        try {
          final songId = parameters['songId'];
          if (songId == null) throw 'Wrong song';
          final playable =
              await apiRepository.getSongWithRecommended(songId: songId);
          if (playable == null) throw 'Wrong song';
          nav.toPlaylistDetails(playableList: playable);
        } catch (error) {
          nav.showSnackBar(error: error);
        }
      }
    };
    final targetLink = linksDefine[mode];
    targetLink?.call();
  }

  @override
  FutureOr onDispose() {}
}
