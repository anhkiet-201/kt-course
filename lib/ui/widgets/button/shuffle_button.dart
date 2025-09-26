import 'package:flutter/cupertino.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/widgets/bouncing_tap_wrapper/bouncing_tap_wrapper.dart';

class ShuffleButton extends StatelessWidget with PlayerControllerProvider {
  const ShuffleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Observer(builder: (snapshot) {
      return BouncingTapWaraper(
        child: GestureDetector(
          onTap: () => playerController.setShuffle(!playerController.isShuffle),
          child: Icon(
            CupertinoIcons.shuffle,
            color: context.color.onBackground
                .withOpacity(playerController.isShuffle ? 1.0 : 0.5),
          ),
        ),
      );
    });
  }
}
