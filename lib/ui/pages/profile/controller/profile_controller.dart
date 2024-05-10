// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/app/navigation/navigator_impl.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/artist/artist.dart';
import 'package:kt_course/core/model/user/user.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'profile_controller.g.dart';

class ProfileController = _ProfileControllerBase with _$ProfileController;

abstract class _ProfileControllerBase extends BaseController
    with Store, AuthControllerProvider, ApiRepositoryProvider {
  @observable
  User? _user;

  @observable
  Artist? _artist;

  ProfileType get type => profile.type;

  final scrollController = ScrollController();

  @computed
  User? get user {
    if (profile is CurrentUserProfile || isCurrent) {
      return authController.user;
    }
    switch (profile) {
      case UserProfile userProfile:
        return userProfile.user;
      default:
        return _user;
    }
  }

  @computed
  Artist? get artist {
    if (profile is CurrentUserProfile || isCurrent) {
      return authController.artist;
    }
    switch (profile) {
      case ArtistProfile artistProfile:
        return artistProfile.artist;
      default:
        return _artist;
    }
  }

  @readonly
  double _appBarBackgroundProgress = 0.0;

  @readonly
  bool _isLoading = false;

  bool get isCurrent {
    return switch (profile) {
      CurrentUserProfile _ => true,
      ArtistProfile artistProfile =>
        artistProfile.artist.id == authController.artist?.id,
      UserProfile userProfile =>
        userProfile.user.uuid == authController.user?.uuid,
      UserProfileByUID userProfileByUID =>
        userProfileByUID.uid == authController.user?.uuid,
      _ => false
    };
  }

  final Profile profile;

  // ignore: unused_element
  _ProfileControllerBase({this.profile = const CurrentUserProfile()}) {
    _initialize();
  }

  @action
  _initialize() async {
    _listenScroll();
    try {
      switch (profile) {
        case CurrentUserProfile _:
          break;
        case UserProfile _:
          if (isCurrent || user?.artistId == null) break;
          _isLoading = true;
          _artist =
              await apiRepository.getArtistProfileById(id: user!.artistId!);
          _isLoading = false;
          break;
        case ArtistProfile _:
          if (isCurrent || artist?.uid == null) break;
          _isLoading = true;
          _user = await apiRepository.getUserByUID(artist!.uid!);
          _isLoading = false;
          break;
        case UserProfileByUID userProfileByUID:
          if (isCurrent) break;
          _isLoading = true;
          _user = await apiRepository.getUserByUID(userProfileByUID.uid);
          if (_user?.artistId != null) {
            _artist =
                await apiRepository.getArtistProfileById(id: _user!.artistId!);
          }
          _isLoading = false;
      }
    } catch (error) {
      log.e(error);
      nav.showSnackBar(error: error);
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

abstract class Profile {
  final ProfileType type;
  const Profile(this.type);
}

class CurrentUserProfile extends Profile {
  const CurrentUserProfile({ProfileType type = ProfileType.user}) : super(type);
}

class ArtistProfile extends Profile {
  final Artist artist;
  const ArtistProfile({required this.artist}) : super(ProfileType.artist);
}

class UserProfile extends Profile {
  final User user;
  const UserProfile({required this.user}) : super(ProfileType.user);
}

class UserProfileByUID extends Profile {
  final String uid;
  const UserProfileByUID({required this.uid}) : super(ProfileType.user);
}

enum ProfileType {
  user,
  artist;

  List<ProfileMenuOptionsItem> get memuOptions => switch (this) {
        user => [
            ProfileMenuOptionsItem(
              lable: 'edit_profile',
              action: nav.toEditProfile,
              icon: Icons.mode_edit_rounded,
            ),
          ],
        artist => [
            ProfileMenuOptionsItem(
              lable: 'manages_songs',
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
