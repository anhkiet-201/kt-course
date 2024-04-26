// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/app/navigation/navigator_impl.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/services/model/artist/artist.dart';
import 'package:kt_course/core/services/model/user/user.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'profile_controller.g.dart';

class ProfileController = _ProfileControllerBase with _$ProfileController;

abstract class _ProfileControllerBase extends BaseController
    with Store, AuthControllerProvider, ApiRepositoryProvider {
  final User? _user;

  late final Artist? _artist;

  final ProfileViewType viewType;

  final scrollController = ScrollController();

  @computed
  User? get user => _user ?? authController.user;

  Artist? get artist => _artist;

  @readonly
  double _appBarBackgroundProgress = 0.0;

  @readonly
  bool _isLoading = false;

  bool get isCurrent => _user == null;

  // ignore: unused_element
  _ProfileControllerBase({User? user, this.viewType = ProfileViewType.user})
      : _user = user {
    _initialize(user);
  }

  _initialize(User? user) async {
    _listenScroll();
    if (user?.artistId != null) {
      _isLoading = true;
      _artist =
          await apiRepository.getArtistProfileById(id: _user?.artistId ?? '');
      _isLoading = false;
    } else {
      _artist = authController.artist;
    }
  }

  @action
  void _listenScroll() {
    final profileHeight = (globalContext?.height ?? 900) * 0.8;
    scrollController.addListener(() {
      final progress = scrollController.offset / profileHeight;
      if (progress < 0) {
        _appBarBackgroundProgress = 0;
      } else if (progress > 1) {
        _appBarBackgroundProgress = 1;
      } else {
        _appBarBackgroundProgress = progress;
      }
    });
  }

  void openEdit() {
    nav.toEditProfile();
  }

  @override
  FutureOr onDispose() {}
}

enum ProfileViewType {
  user,
  artist;

  List<ProfileMenuOptionsItem> get memuOptions => switch (this) {
        user => [
            ProfileMenuOptionsItem(
              lable: 'Edit profile',
              action: nav.toEditProfile,
              icon: Icons.mode_edit_rounded,
            ),
          ],
        artist => [
            ProfileMenuOptionsItem(
              lable: 'Manage songs',
              action: nav.toManageUploadedSongs,
              icon: Icons.mode_edit_rounded,
            ),
          ]
      };
}

class ProfileMenuOptionsItem {
  final String lable;
  final Function() action;
  final IconData icon;
  const ProfileMenuOptionsItem({
    required this.lable,
    required this.action,
    required this.icon,
  });
}
