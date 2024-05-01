import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';

class BottomSpacing extends StatelessWidget with PlayerControllerProvider {
  const BottomSpacing({super.key});

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) => playerController.hasPlayer
          ? const SizedBox(
              height: 80,
            )
          : const SizedBox.shrink(),
    );
  }
}
