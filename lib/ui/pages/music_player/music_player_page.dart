import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/duration_extensions.dart';
import 'package:kt_course/common/extensions/hero_animation_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/mobile_ads/ads_type/ads_type.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/pages/music_player/controller/music_player_controller.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';
import 'package:kt_course/ui/widgets/add_play_list_button/add_play_list_button.dart';
import 'package:kt_course/ui/widgets/ads/s_ads.dart';
import 'package:kt_course/ui/widgets/button/loop_button.dart';
import 'package:kt_course/ui/widgets/button/play_button.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/button/shuffle_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';

class MusicPlayerPage extends StatelessWidget
    with
        ControllerProvider<MusicPlayerController>,
        PlayerControllerProvider,
        AuthControllerProvider {
  const MusicPlayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          SizedBox(
            height: context.height,
            width: context.width,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Observer(builder: (context) {
                    return SImage(
                      url: playerController.currentPlay?.song.cover ?? '',
                      fit: BoxFit.cover,
                      height: context.height,
                      width: context.width,
                    );
                  }),
                ),
                ClipRRect(
                  // Clip it cleanly.
                  borderRadius: BorderRadius.circular(8),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      color: Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ).heroTag('background', reverse: true),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _player,
                _body,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget get _player => Builder(builder: (context) {
        return SizedBox(
          height: context.height,
          width: context.width,
          child: Stack(
            children: [
              Container(
                height: context.height,
                width: context.width,
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                      Colors.transparent,
                      Colors.transparent,
                      context.color.background
                    ])),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SafeArea(
                            child: AppBar(
                      backgroundColor: Colors.transparent,
                      surfaceTintColor: Colors.transparent,
                      centerTitle: true,
                      title: Text(playerController.playableList?.name
                              .tr(context: context) ??
                          ''),
                      titleTextStyle: context.textTheme.titleMedium,
                      actions: [
                        GestureDetector(
                          onTap: () {
                            nav.showConfirm(_menu(context));
                          },
                          child: const Icon(
                            Icons.more_vert_rounded,
                          ),
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                      ],
                    )).animate().fade(
                          duration: 300.ms,
                          delay: 300.ms,
                        ),
                    Expanded(
                      child: Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Observer(builder: (context) {
                            return authController.isPremium
                                ? SizedBox.square(
                                    dimension: context.width * 0.7,
                                    child: SImage(
                                      url: playerController
                                              .currentPlay?.song.cover ??
                                          '',
                                    ).heroTag('avt'),
                                  )
                                : SAds(
                                    BannerType.adaptive(
                                      size: AdSize(
                                        width: (context.width * 0.7).toInt(),
                                        height: (context.width * 0.7).toInt(),
                                      ),
                                    ),
                                  );
                          }),
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        _songDescription,
                        _controlBar,
                        const SizedBox(
                          height: 20,
                        )
                      ],
                    ).animate().fade(
                          duration: 300.ms,
                          delay: 300.ms,
                        ),
                  ],
                ),
              )
            ],
          ),
        );
      });

  Widget _menu(BuildContext context) => Builder(builder: (_) {
        final ctrl = controller(context);
        return Column(
          children: [
            const SizedBox(
              height: 16,
            ),
            _buidMenuItem(
              action: ctrl.share,
              icon: Icons.share_rounded,
              label: 'share_this_song',
            ),
            const SizedBox(
              height: 16,
            ),
            _buidMenuItem(
              action: () {
                final songId = playerController.currentPlay?.song.id;
                if (songId == null) return;
                nav.toReport(songId);
              },
              icon: Icons.report_outlined,
              label: 'report_this_song',
            ),
            const SizedBox(
              height: 16,
            ),
          ],
        );
      });

  Widget _buidMenuItem({
    required Function() action,
    required IconData icon,
    required String label,
    Color? color,
  }) =>
      Builder(builder: (context) {
        return Container(
          decoration: BoxDecoration(
              color: Color.lerp(
                  context.color.background, SColors.cardContainer, 0.5),
              borderRadius: BorderRadius.circular(10)),
          margin: const EdgeInsets.symmetric(horizontal: 10),
          child: TextButton(
            onPressed: () {
              nav.pop();
              action();
            },
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Icon(
                      icon,
                      color: color ?? context.color.onBackground,
                    ),
                  ),
                  Text(
                    label.tr(),
                    style: context.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        );
      });

  Widget get _songDescription => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Observer(builder: (context) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${playerController.currentPlay?.song.name}',
                      style: context.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${playerController.currentPlay?.artist.name}',
                      style: context.textTheme.titleSmall?.copyWith(
                          color: context.color.onBackground.withOpacity(0.5)),
                    ).heroTag('artist')
                  ],
                );
              }),
              const AddToPlayListButton(
                size: 30,
              ),
            ],
          ),
        );
      });

  Widget get _sliderBar => Observer(builder: (context) {
        final ctrl = controller(context);
        final duration = playerController.duration.toDouble();
        final position = ctrl.playPosition;
        final parsePosition = position > duration ? duration : position;
        return Row(
          children: [
            Text(
              Duration(milliseconds: position).toHms,
            ),
            Expanded(
              child: Slider(
                label: Duration(milliseconds: position).toHms,
                value: parsePosition.toDouble(),
                onChangeStart: ctrl.onStartSeek,
                onChanged: ctrl.onSeeking,
                onChangeEnd: ctrl.onEndSeek,
                max: duration,
                inactiveColor: context.color.onBackground,
              ),
            ),
            Text(
              Duration(milliseconds: duration.toInt()).toHms,
            ),
          ],
        );
      });

  Widget get _controlBar => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              _sliderBar,
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const ShuffleButton(),
                  Expanded(
                    child: Observer(builder: (context) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SButton(
                            expand: false,
                            style: SButtonStyle.text,
                            onPressed: playerController.previous,
                            child: Observer(builder: (context) {
                              return Icon(
                                Icons.skip_previous_rounded,
                                color: context.color.onBackground.withOpacity(
                                    playerController.hasPrevious ? 1.0 : 0.3),
                                size: 40,
                              );
                            }),
                          ),
                          const Expanded(
                            child: Center(
                              child: PlayButton(),
                            ),
                          ),
                          SButton(
                            expand: false,
                            style: SButtonStyle.text,
                            onPressed: playerController.next,
                            child: Observer(builder: (context) {
                              return Icon(
                                Icons.skip_next_rounded,
                                color: context.color.onBackground.withOpacity(
                                    playerController.hasNext ? 1.0 : 0.3),
                                size: 40,
                              );
                            }),
                          ),
                        ],
                      );
                    }),
                  ),
                  const LoopButton(),
                ],
              ),
            ],
          ),
        );
      });

  Widget get _artistInfoCard => Observer(builder: (context) {
        final artist = playerController.currentPlay?.artist;
        return Visibility(
          visible: artist != null,
          child: SButton(
            style: SButtonStyle.wrapItem,
            onPressed: () {
              nav.toProfile(profile: ArtistProfile(artist: artist!));
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 56, vertical: 28),
              child: SizedBox(
                width: context.width * 0.8,
                height: context.width * 0.8,
                child: Stack(
                  children: [
                    SImage(
                      url: artist?.thumbnail ?? '',
                      width: context.width * 0.8,
                      height: context.width * 0.8,
                      borderRadius: BorderRadius.circular(10),
                    ).heroTag('avatar_artist'),
                    SizedBox(
                      width: context.width * 0.8,
                      height: context.width * 0.8,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'artist_info'.tr(),
                                  style:
                                      context.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  '${artist?.name}',
                                  style:
                                      context.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  artist?.description ?? '',
                                  style:
                                      context.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white.withOpacity(0.7),
                                  ),
                                ),
                                const Spacer(),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: SizedBox(
                                    width: 90,
                                    height: 35,
                                    child: IconButton.outlined(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20),
                                        onPressed: () {},
                                        icon: Text(
                                          'follow'.tr(),
                                          style: context.textTheme.titleSmall
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w600),
                                        )),
                                  ),
                                )
                              ]),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      });

  Widget get _body => Builder(builder: (context) {
        return DecoratedBox(
          decoration: BoxDecoration(color: context.color.background),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _description,
              _artistInfoCard,
            ],
          ),
        );
      });

  Widget get _description => Observer(builder: (context) {
        return Visibility(
          visible:
              (playerController.currentPlay?.song.description ?? '').isNotEmpty,
          child: Container(
            width: context.width * 0.8,
            margin: const EdgeInsets.symmetric(horizontal: 56, vertical: 28),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.color.primary.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              playerController.currentPlay?.song.description ?? '',
            ),
          ),
        );
      });
}
