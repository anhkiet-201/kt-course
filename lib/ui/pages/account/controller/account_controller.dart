// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'account_controller.g.dart';

class AccountController = _AccountControllerBase with _$AccountController;

abstract class _AccountControllerBase extends BaseController
    with Store, AuthControllerProvider {
  void openArtistManager() {
    if (authController.user?.artistId == null) {
      nav.toArtistRegister();
      return;
    }
    nav.toProfile(profile: const CurrentUserProfile(type: ProfileType.artist));
  }

  void openProfile() => nav.toProfile();

  Future<void> changePassword() async {
    nav.showSnackBar(message: 'We will send a email to re-new password!');
    await authController.sendEmailReset(email: authController.user?.email);
    nav.showSnackBar(message: 'Re-new password was sent!');
  }

  @override
  FutureOr onDispose() {}
}
