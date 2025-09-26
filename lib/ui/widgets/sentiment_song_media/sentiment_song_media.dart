import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/global/demo_player/demo_player_controller_provider.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';
import 'package:kt_course/ui/widgets/wave_progress/wave_progress.dart';

class SentimentSongMediaWidget extends StatelessWidget
    with DemoPlayerControllerProvider {
  const SentimentSongMediaWidget({
    super.key,
    required this.nativeSong,
    required this.start,
    required this.end,
    this.sentimentId,
  });
  final NativeSong nativeSong;
  final int start;
  final int end;
  final String? sentimentId;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          color:
              Color.lerp(context.color.background, SColors.cardContainer, 0.5),
          borderRadius: BorderRadius.circular(5)),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 50,
            child: SImage(
              url: nativeSong.song.cover,
              borderRadius: BorderRadius.circular(5),
            )
                .animate(onPlay: (controller) => controller.repeat())
                .shake(duration: 1.seconds, delay: 3.seconds),
          ),
          const SizedBox(
            width: 8,
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 100,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  nativeSong.song.name,
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  nativeSong.artist.name,
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.color.onBackground.withOpacity(0.5),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                )
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Observer(builder: (context) {
                return WaveProgress(
                  height: 25,
                  waveRate: 3,
                  endProgress:
                      demoPlayerController.playId == sentimentId
                          ? demoPlayerController.progress
                          : 0,
                );
              }),
            ),
          ),
          SButton(
            style: SButtonStyle.wrapItem,
            expand: false,
            onPressed: () {
              if (demoPlayerController.isPlaying) {
                demoPlayerController.stop();
              } else {
                demoPlayerController.play(
                  song: nativeSong.song,
                  start: start,
                  end: end,
                  playId: sentimentId,
                );
              }
            },
            child: Observer(builder: (context) {
              return demoPlayerController.isLoading &&
                      demoPlayerController.playId == sentimentId
                  ? const Padding(
                      padding: EdgeInsets.all(6.0),
                      child: SizedBox.square(
                        dimension: 12,
                        child: CircularProgressIndicator(),
                      ),
                    )
                  : Icon(
                      demoPlayerController.isPlaying &&
                              demoPlayerController.playId ==
                                  sentimentId
                          ? Icons.pause_circle_filled_rounded
                          : Icons.play_circle_fill_rounded,
                      color: context.color.primary,
                    );
            }),
          )
        ],
      ),
    );
  }
}
