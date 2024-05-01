import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/widgets/add_play_list_button/controller/add_play_list_button_controller.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:provider/provider.dart';

class AddToPlayListButton extends StatelessWidget {
  const AddToPlayListButton({super.key, this.size = 24, this.songId});
    final double size;
    final String? songId;

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) => AddPlayListButtonController(),
      child: _AddToPlayListButton(size: size, songId),
    );
  }
}

class _AddToPlayListButton extends StatelessWidget
    with PlayerControllerProvider, ApiRepositoryProvider, ControllerProvider<AddPlayListButtonController> {
  const _AddToPlayListButton(this.songId, {required this.size});
  final double size;
  final String? songId;

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Observer(
      builder: (context) {
        return SButton(
        onPressed: () {
          nav.toAddToPlayList(songId: songId ?? playerController.currentPlay!.song.id);
        },
        expand: false,
        style: SButtonStyle.wrapItem,
        child: ctrl.isExistsInPlaylist
            ? Icon(
                Icons.check_circle_outline_rounded,
                color: context.color.primary,
                size: size,
              )
            : Icon(
                Icons.add_circle_outline_rounded,
                color: context.color.onBackground,
                size: size,
              ),
      );
      }
    );
  }

  Widget get _loading => SizedBox.square(dimension: size, child: const CircularProgressIndicator(),);


}
