import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/core/model/play_list/play_list.dart';
import 'package:kt_course/gen/assets.gen.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/widgets/add_to_play_list/controller/add_to_play_list_controller.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';

class AddToPlayList extends StatelessWidget
    with ControllerProvider<AddToPlayListController>, AuthControllerProvider {
  const AddToPlayList({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              _createPlaylist,
              Observer(builder: (context) {
                return Visibility(
                  visible: ctrl.addedList.isNotEmpty,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 16.0, left: 16),
                        child: Text(
                          'Đã thêm vào',
                          style: context.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      _addedList,
                    ],
                  ),
                );
              }),
              Observer(builder: (context) {
                return Visibility(
                  visible: ctrl.notAddedList.isNotEmpty,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 16.0, left: 16),
                        child: Text(
                          'Playlist chưa được thêm vào',
                          style: context.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      _notDddedList,
                    ],
                  ),
                );
              }),
              const SizedBox(height: 72,),
            ],
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          right: 16,
          child: SButton(
            onPressed: nav.pop,
            child: const Text(
              'Done',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget get _createPlaylist => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 56, vertical: 16),
        child: SButton(
          child: const Text(
            'Tạo danh sách phát mới',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          onPressed: () {
            nav.toCreatePlaylist();
          },
        ),
      );

  Widget get _addedList => Observer(builder: (context) {
        final ctrl = controller(context);
        return Column(
          children: [
            for (int i = 0; i < ctrl.addedList.length; i++)
              _buildPlaylistItem(ctrl.addedList[i])
          ],
        );
      });

  Widget get _notDddedList => Observer(builder: (context) {
        final ctrl = controller(context);
        return Column(
          children: [
            for (int i = 0; i < ctrl.notAddedList.length; i++)
              _buildPlaylistItem(ctrl.notAddedList[i], isAdded: false)
          ],
        );
      });

  Widget _buildPlaylistItem(PlayList playList, {bool isAdded = true}) =>
      Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: SizedBox(
            height: 60,
            child: Row(
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: SImage(
                    url: playList.avatarPlaylist ??
                        Assets.images.background.path,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const SizedBox(
                  width: 16,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      playList.name == authController.user?.uuid
                          ? 'Bài hát đã thích'
                          : playList.name,
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${playList.songs.length} bài hát',
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.color.onBackground.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                _buildCheckButton(
                  playList,
                  isAdded: isAdded,
                ),
              ],
            ),
          ),
        );
      });

  Widget _buildCheckButton(PlayList playList, {bool isAdded = true}) =>
      Observer(builder: (context) {
        final ctrl = controller(context);
        final list = (isAdded ? ctrl.addedList : ctrl.notAddedList)
            .map((e) => e.songs)
            .expand((element) => element);
        return Checkbox(
          value: list.contains(ctrl.songId),
          onChanged: (value) {
            if (value ?? false) {
              ctrl.select(playList);
            } else {
              ctrl.remove(playList);
            }
          },
          checkColor: context.color.onBackground,
          shape: const CircleBorder(),
        );
      });
}
