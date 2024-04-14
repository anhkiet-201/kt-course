import 'package:flutter/material.dart';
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
  const PlaylistDetails({super.key});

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
          ).heroTag('song_background${ctrl.firstSong.song.id}'),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  children: [
                    SImage(
                      url: ctrl.firstSong.song.cover,
                    ).heroTag('song_cover${ctrl.firstSong.song.id}'),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: SafeArea(
                        child: SizedBox.square(
                          dimension: 50,
                          child: SCloseButton(),
                        ),
                      ),
                    ).animate().fade(duration: 300.ms)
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
        ],
      ),
    );
  }

  Widget get _body => Builder(builder: (context) {
        final ctrl = controller(context);
        return Column(
          children: [
            Row(
              children: [
                Observer(builder: (context) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 50,
                      child: SButton(
                        style: SButtonStyle.text,
                        onPressed: () {
                          if (playerController.currentPlay?.song.id ==
                              ctrl.firstSong.song.id) {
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
                          final isCurrentPlay = playerController
                                      .currentPlay?.song.id ==
                                  ctrl.firstSong.song.id &&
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
                  );
                }),
                const SizedBox(
                  width: 10,
                ),
                Text(ctrl.totalDuration)
              ],
            ),
            _listSong,
          ],
        );
      }).animate().fade(duration: 300.ms);

  Widget get _listSong => Observer(builder: (context) {
        final ctrl = controller(context);
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              for (int i = 0; i < ctrl.data.length; i++)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: 75,
                    child: Row(
                      children: [
                        AspectRatio(
                          aspectRatio: 1,
                          child: SImage(
                            url: ctrl.data[i].song.cover,
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(ctrl.data[i].song.name),
                            Text(ctrl.data[i].artist.name),
                            Text(Duration(
                                    milliseconds: ctrl.data[i].song.duration)
                                .toHms),
                          ],
                        )
                      ],
                    ),
                  ),
                )
            ],
          ),
        );
      });
}
