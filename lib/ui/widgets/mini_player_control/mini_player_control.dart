import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/hero_animation_extensions.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/widgets/button/play_button.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';
import 'package:text_scroll/text_scroll.dart';

class MiniPlayerControl extends StatelessWidget with PlayerControllerProvider {
  const MiniPlayerControl({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: playerController.currentIndexAudio == null,
      child: SafeArea(
        child: SButton(
          style: SButtonStyle.normal,
          onPressed: () {
            nav.toMusicPlayer();
          },
          child: SizedBox(
            width: context.width,
            height: 62,
            child: Stack(
              children: [
                SizedBox(
                  height: 62,
                  width: context.width,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Observer(
                          builder: (context) {
                            return SImage(
                              url: playerController.currentPlay?.song.cover ?? '',
                              fit: BoxFit.cover,
                              width: context.width,
                            );
                          }
                        ),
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
                ).heroTag(
                  'background',
                  reverse: true,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            _buildAudioCover,
                            _buildSongInfo,
                            _buildAddButton(context),
                            _buildPlayButton(),
                          ],
                        ),
                      ),
                      _buildSliderBar()
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Expanded get _buildSongInfo => Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Observer(
          builder: (context) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextScroll(
                  '${playerController.currentPlay?.song.name}     ',
                  mode: TextScrollMode.endless,
                  pauseBetween: const Duration(seconds: 3),
                  style: context.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.color.onBackground),
                  textAlign: TextAlign.right,
                  fadedBorder: true,
                  fadedBorderWidth: 0.05,
                ),
                TextScroll(
                  '${playerController.currentPlay?.artist.name}     ',
                  mode: TextScrollMode.endless,
                  pauseBetween: const Duration(seconds: 3),
                  style: context.textTheme.labelMedium?.copyWith(
                      color: context.color.onBackground.withOpacity(0.5)),
                  textAlign: TextAlign.right,
                  fadedBorder: true,
                  fadedBorderWidth: 0.05,
                ).heroTag('artist')
              ],
            );
          }
        ),
      ),
    );

  GestureDetector _buildAddButton(BuildContext context) {
    return GestureDetector(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Icon(
          Icons.add_circle_outline_rounded,
          color: context.color.onBackground,
        ),
      ),
    );
  }

  Widget _buildPlayButton() {
    return const PlayButton(size: 24,);
  }

  ClipRRect get _buildAudioCover => ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: SizedBox.square(
        dimension: 44,
        child: Observer(
          builder: (context) {
            return SImage(
              url: playerController.currentPlay?.song.cover,
            ).heroTag('avt');
          }
        ),
      ),
    );

  Padding _buildSliderBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Observer(
          builder: (context) {
            final duration = playerController.duration;
            final position = playerController.position;
            final parsePosition =
                position > duration ? duration : position;
            final progress =
                duration == 0.0 ? 0.0 : parsePosition / duration;
            return SizedBox(
              height: 2,
              width: (context.width - 50) * progress,
              child: DecoratedBox(
                decoration:
                    BoxDecoration(color: context.color.onBackground),
              ),
            );
          }),
    );
  }
}
