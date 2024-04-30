import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:just_audio/just_audio.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';

class LoopButton extends StatelessWidget with PlayerControllerProvider {
  const LoopButton({super.key, this.size = 24});
  final double size;

  @override
  Widget build(BuildContext context) {
    return SButton(
      expand: false,
      style: SButtonStyle.text,
      onPressed: () {
        playerController.setLoopMode(
          LoopMode.values[
              (playerController.loopMode.index + 1) % LoopMode.values.length],
        );
      },
      child: Observer(builder: (_) {
        return Icon(
          switch (playerController.loopMode) {
            LoopMode.all => Icons.repeat_outlined,
            LoopMode.one => Icons.repeat_one_outlined,
            LoopMode.off => Icons.repeat_outlined
          },
          color: context.color.onBackground.withOpacity(
              playerController.loopMode != LoopMode.off ? 1.0 : 0.5),
          size: size,
        );
      }),
    );
  }
}
