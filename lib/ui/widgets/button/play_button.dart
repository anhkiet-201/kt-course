import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/global/player/controller/player_controller.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class PlayButton extends StatelessWidget with PlayerControllerProvider {
  const PlayButton({super.key, this.size = 50});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        final state = playerController.playState;
        return SButton(
          expand: false,
          style: SButtonStyle.text,
          onPressed: () {
            switch (state) {
              case PlayState.playing:
                playerController.pause();
                break;
              case PlayState.pause:
                playerController.play();
                break;
              case PlayState.finish:
                playerController.replay();
              default:
                break;
            }
          },
          child: Observer(builder: (context) {
            switch (state) {
              case PlayState.loading:
                return LoadingAnimationWidget.prograssiveDots(
                    color: context.color.onBackground, size: 50);
              case PlayState.playing:
              case PlayState.pause:
                return Icon(
                  state == PlayState.playing
                      ? Icons.pause_circle_filled_rounded
                      : Icons.play_circle_fill_rounded,
                  color: context.color.onBackground,
                  size: size,
                );
              case PlayState.finish:
                if (playerController.hasNext) {
                  return LoadingAnimationWidget.prograssiveDots(
                    color: context.color.onBackground,
                    size: size,
                  );
                }
                return Icon(
                  Icons.replay_circle_filled_rounded,
                  color: context.color.onBackground,
                  size: size,
                );
            }
          }),
        );
      },
    );
  }
}
