import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/gen/assets.gen.dart';
import 'package:kt_course/ui/widgets/add_play_list_button/add_play_list_button.dart';
import 'package:lottie/lottie.dart';
import 'package:sticky_headers/sticky_headers.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/duration_extensions.dart';
import 'package:kt_course/common/extensions/hero_animation_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/global/player/controller/player_controller.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/widgets/button/close_button.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';
import 'package:kt_course/ui/widgets/playlist_details/controller/playlist_details_controller.dart';

class PlaylistDetails extends StatelessWidget
    with
        ControllerProvider<PlaylistDetailsController>,
        PlayerControllerProvider {
  const PlaylistDetails({super.key, this.typeIndex});
  final int? typeIndex;

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          SizedBox(
            width: context.width,
            height: context.height,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Color.lerp(context.color.background, Colors.black, 0.1),
              ),
            ),
          ).heroTag(
              'song_background${ctrl.playableList.cover}${typeIndex ?? ''}'),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: Stack(
                    children: [
                      SImage(
                        width: context.width,
                        height: context.width,
                        url: ctrl.playableList.cover,
                      ).heroTag(
                          'song_cover${ctrl.playableList.id}${typeIndex ?? ''}'),
                      const Align(
                        alignment: Alignment.topLeft,
                        child: SafeArea(
                          child: SizedBox.square(
                            dimension: 50,
                            child: SCloseButton(),
                          ),
                        ),
                      ).animate().fade(duration: 300.ms),
                      Positioned(
                        bottom: 25,
                        left: 16,
                        right: 16,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors.primaries[
                                    ctrl.playableList.id.hashCode %
                                        Colors.primaries.length],
                              ),
                              child: const SizedBox(
                                height: 25,
                                width: 5,
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  ctrl.playableList.type.title.tr(),
                                  style: context.textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                DecoratedBox(
                                  decoration: BoxDecoration(
                                      color: Colors.black12,
                                      borderRadius: BorderRadius.circular(2)),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 2),
                                    child: Text(
                                      ctrl.playableList.name.tr(),
                                      style: context.textTheme.titleMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.primaries[
                                ctrl.playableList.id.hashCode %
                                    Colors.primaries.length],
                          ),
                          child: const SizedBox(
                            height: 5,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      // SizedBox(
                      //   width: double.maxFinite,
                      //   height: double.maxFinite,
                      //   child: DecoratedBox(
                      //     decoration: BoxDecoration(
                      //       gradient: LinearGradient(
                      //         begin: Alignment.topCenter,
                      //         end: Alignment.bottomCenter,
                      //         colors: [
                      //           Colors.transparent,
                      //           Colors.black38,
                      //           Color.lerp(context.color.background, Colors.black,
                      //                   0.1) ??
                      //               context.color.background,
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      // )
                    ],
                  ),
                ),
                _body,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget get _body => Builder(builder: (context) {
        final ctrl = controller(context);
        return StickyHeader(
          header: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  width: 50,
                  child: SButton(
                    style: SButtonStyle.wrapItem,
                    onPressed: () {
                      if (playerController.playableList?.id ==
                          ctrl.playableList.id) {
                        switch (playerController.playState) {
                          case PlayState.loading:
                            break;
                          case PlayState.pause:
                            playerController.play();
                            break;
                          case PlayState.playing:
                            playerController.pause();
                            break;
                          case PlayState.finish:
                            ctrl.play();
                            break;
                        }
                      } else {
                        ctrl.play();
                      }
                    },
                    child: Observer(builder: (context) {
                      final isCurrentPlay = playerController.playableList?.id ==
                              ctrl.playableList.id &&
                          playerController.playState == PlayState.playing;
                      return Icon(
                        isCurrentPlay
                            ? Icons.pause_circle_filled_rounded
                            : Icons.play_circle_fill_rounded,
                        size: 50,
                        color: context.color.primary,
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Text(ctrl.totalDuration)
            ],
          ),
          content: Column(
            children: [
              _listSong,
            ],
          ),
        );
      }).animate().fade(duration: 300.ms);

  Widget get _listSong => Observer(builder: (context) {
        final ctrl = controller(context);
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              for (int i = 0; i < ctrl.playableList.song.length; i++)
                _buildSongItem(ctrl.playableList.song[i], i)
            ],
          ),
        );
      });

  Widget _buildSongItem(NativeSong nativeSong, int index) {
    return Builder(builder: (context) {
      final ctrl = controller(context);
      return SButton(
        style: SButtonStyle.wrapItem,
        onPressed: () {
          if (playerController.currentPlay?.song.id == nativeSong.song.id) {
            nav.toMusicPlayer();
            return;
          }
          ctrl.play(index: index);
        },
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Colors.transparent,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              height: 75,
              child: Row(
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: SImage(
                      url: nativeSong.song.cover,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        nativeSong.song.name,
                        style: context.textTheme.titleSmall,
                      ),
                      Text(
                        nativeSong.artist.name,
                        style: context.textTheme.labelMedium?.copyWith(
                            color: context.color.onBackground.withOpacity(0.5)),
                      ),
                      Text(
                        Duration(milliseconds: nativeSong.song.duration).toHms,
                        style: context.textTheme.labelMedium?.copyWith(
                            color: context.color.onBackground.withOpacity(0.5)),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Observer(builder: (_) {
                    if (playerController.currentPlay?.song.id ==
                        nativeSong.song.id) {
                      return Lottie.asset(Assets.lotties.musicWave, width: 20);
                    }
                    return const SizedBox.shrink();
                  }),
                  const SizedBox(
                    width: 16,
                  ),
                  AddToPlayListButton(
                    songId: nativeSong.song.id,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
