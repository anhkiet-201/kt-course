import 'dart:ui';

import 'package:custom_pop_up_menu/custom_pop_up_menu.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/hero_animation_extensions.dart';
import 'package:kt_course/common/extensions/iterable_extension.dart';
import 'package:kt_course/common/extensions/number_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';
import 'package:kt_course/ui/widgets/avatar/avatar.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/follow_button/controller/follow_button.dart';
import 'package:kt_course/ui/widgets/follow_view/controller/follow_view_controller.dart';
import 'package:kt_course/ui/widgets/profile_recent_sentiment/profile_recent_sentiment.dart';

class ProfilePage extends StatelessWidget
    with ControllerProvider<ProfileController>, AuthControllerProvider {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _appBar,
      body: SingleChildScrollView(
        controller: controller(context).scrollController,
        child: Column(
          children: [
            _profile,
            _fotter,
          ],
        ),
      ),
      floatingActionButton: ctrl.isCurrent && ctrl.type == ProfileType.artist
          ? SizedBox.square(
              dimension: 60,
              child: SButton(
                onPressed: nav.toUploadMusic,
                child: Icon(
                  Icons.upload_rounded,
                  color: context.color.onBackground,
                ),
              ))
          : null,
    );
  }

  PreferredSize get _appBar => PreferredSize(
        preferredSize: const Size(double.infinity, kToolbarHeight),
        child: Observer(builder: (context) {
          final ctrl = controller(context);
          return AppBar(
            backgroundColor: context.color.background
                .withOpacity(ctrl.appBarBackgroundProgress),
            surfaceTintColor: Colors.transparent,
            actions: [
              if (ctrl.isCurrent) _menuButton,
              const SizedBox(
                width: 16,
              ),
            ],
          );
        }),
      );

  Widget get _profile => Observer(builder: (context) {
        final ctrl = controller(context);
        return (ctrl.user != null || ctrl.artist != null)
            ? SizedBox(
                width: double.infinity,
                height: context.height * 0.8,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    switch (ctrl.type) {
                      ProfileType.user => Avatar.user(
                          user: ctrl.user!,
                          radius: 0,
                        ).heroTag('avatar'),
                      ProfileType.artist => Avatar.artist(
                          artist: ctrl.artist!,
                          radius: 0,
                        ).heroTag('avatar_artist')
                    },
                    _profileInfo
                  ],
                ),
              )
            : const SizedBox.shrink();
      });

  Widget get _profileInfo => Builder(builder: (context) {
        final ctrl = controller(context);
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
            Colors.transparent,
            Colors.black26,
            context.color.background
          ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
          child: Column(
            children: [
              const Spacer(),
              // Name
              Observer(builder: (context) {
                return Text(
                  '${switch (ctrl.type) {
                    ProfileType.user => ctrl.user?.name,
                    ProfileType.artist => ctrl.artist?.name
                  }}',
                  style: context.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                );
              }),
              const SizedBox(
                height: 10,
              ),

              /// Email
              Observer(builder: (context) {
                return switch (ctrl.type) {
                  ProfileType.user => Text(
                      '${ctrl.user?.email}',
                      style: context.textTheme.labelLarge,
                    ),
                  ProfileType.artist => Text(
                      'listens'.tr(args: [
                        (ctrl.artist?.totalListenCount ?? 0).decimalFormat
                      ]),
                      style: context.textTheme.labelLarge,
                    )
                };
              }),
              const SizedBox(
                height: 10,
              ),

              /// Flow info
              Observer(builder: (context) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SButton(
                      style: SButtonStyle.wrapItem,
                      expand: false,
                      onPressed: (ctrl.type != ProfileType.artist
                                  ? (ctrl.user?.follower ?? 0)
                                  : (ctrl.artist?.follower ?? 0)) !=
                              0
                          ? () {
                              nav.toFollowView(
                                  id: ctrl.type != ProfileType.artist
                                      ? (ctrl.user?.uuid ?? '')
                                      : (ctrl.artist?.id ?? ''),
                                  type: FollowViewType.follower);
                            }
                          : null,
                      child: Text(
                        'num_of_follower'.tr(args: [
                          '${ctrl.type != ProfileType.artist ? (ctrl.user?.follower ?? 0) : (ctrl.artist?.follower ?? 0)}'
                        ]),
                        style: context.textTheme.labelLarge,
                      ),
                    ),
                    if (ctrl.type != ProfileType.artist)
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: SButton(
                          style: SButtonStyle.wrapItem,
                          expand: false,
                          onPressed: (ctrl.user?.follower ?? 0) != 0
                              ? () {
                                  nav.toFollowView(
                                      id: ctrl.user?.uuid ?? '',
                                      type: FollowViewType.following);
                                }
                              : null,
                          child: Text(
                            'num_of_following'
                                .tr(args: ['${ctrl.user?.following ?? 0}']),
                            style: context.textTheme.labelLarge,
                          ),
                        ),
                      ),
                  ],
                );
              }),
              const SizedBox(
                height: 10,
              ),

              /// Flow button
              _flowButton
            ],
          ).animate().fade(duration: 500.ms),
        );
      });

  Widget get _flowButton => Builder(builder: (context) {
        final ctrl = controller(context);
        return Visibility(
          visible: !controller(context).isCurrent,
          child: FollowButton(
            id: ctrl.profile.type == ProfileType.user
                ? (ctrl.user?.uuid ?? '')
                : (ctrl.artist?.id ?? ''),
            type: ctrl.type.name,
          ),
        );
      });

  Widget get _fotter => Builder(
    builder: (context) {
      final ctrl = controller(context);
      return switch(ctrl.type) {
        ProfileType.user => ProfileRecentSentiment(profile: ctrl.profile),
        _ => SizedBox()
      };
    }
  );

  Widget get _menuButton => Builder(builder: (context) {
        final ctrl = controller(context);
        final customMenuCtrl = CustomPopupMenuController();
        return CustomPopupMenu(
          controller: customMenuCtrl,
          arrowColor: context.color.background.withOpacity(0.5),
          menuBuilder: () {
            return Container(
              constraints: BoxConstraints(
                maxWidth: context.width * 0.4,
              ),
              decoration: BoxDecoration(
                color: context.color.background.withOpacity(0.5),
                borderRadius: BorderRadius.circular(4),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: 5,
                    sigmaY: 5,
                  ),
                  child: Column(
                    children: ctrl.type.memuOptions
                        .map((e) {
                          return TextButton(
                            onPressed: () {
                              customMenuCtrl.hideMenu();
                              e.action();
                            },
                            style: TextButton.styleFrom(
                                shape: const RoundedRectangleBorder()),
                            child: Text(
                              e.lable.tr(),
                              style: TextStyle(
                                color: context.color.onBackground,
                              ),
                            ),
                          );
                        })
                        .cast<Widget>()
                        .interleavedInsert(Container(
                          height: 1,
                          color: context.color.onBackground.withOpacity(0.3),
                        ))
                        .toList(),
                  ),
                ),
              ),
            );
          },
          pressType: PressType.singleClick,
          child: Icon(
            Icons.more_horiz_rounded,
            color: context.color.onBackground,
          ),
        );
      });
}
