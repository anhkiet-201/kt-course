import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/core/model/play_list/play_list.dart';
import 'package:kt_course/core/model/play_list_extra_data/play_list_extra_data.dart';
import 'package:kt_course/gen/assets.gen.dart';
import 'package:kt_course/global/api/api_controller_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/player/controller/player_controller.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/pages/library/controller/library_controller.dart';
import 'package:kt_course/ui/widgets/avatar/avatar.dart';
import 'package:kt_course/ui/widgets/bouncing_tap_wrapper/bouncing_tap_wrapper.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';

class LibraryPage extends StatelessWidget
    with
        ControllerProvider<LibraryController>,
        ApiControllerProvider,
        AuthControllerProvider,
        PlayerControllerProvider {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: const Size(double.infinity, kToolbarHeight),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  const Avatar(
                    size: 40,
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  Text(
                    'Library',
                    style: context.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  SButton(
                    onPressed: () => nav.toCreatePlaylist(),
                    expand: false,
                    style: SButtonStyle.wrapItem,
                    child: Icon(
                      Icons.add_circle_outline_rounded,
                      size: 30,
                      color: context.color.onBackground,
                    ),
                  )
                ],
              ),
            ),
          )),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          top: 16,
        ),
        child: Column(
          children: [_playlist],
        ),
      ),
    );
  }

  Widget get _playlist => Observer(builder: (context) {
        return Visibility(
          visible: apiController.playList.isNotEmpty,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16, top: 8),
                child: Text(
                  'playlists'.tr(),
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IgnorePointer(
                ignoring: controller(context).loadingList.isNotEmpty,
                child: Column(
                  children: [
                    for (int i = 0; i < apiController.playList.length; i++)
                      _buildPlaylistItem(
                        apiController.playList[i],
                        context: context,
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      });

  Widget _buildPlaylistItem(
    PlayList playList, {
    required BuildContext context,
  }) {
    final ctrl = controller(context);
    return CupertinoContextMenu(
      actions: [
        CupertinoContextMenuAction(
          isDestructiveAction: true,
          onPressed: () => ctrl.deletePlaylist(playList),
          child: Text('delete_playlist'.tr(context: context)),
        )
      ],
      child: Material(
        color: context.color.background,
        child: GestureDetector(
          onTap: () => playList.songs.isEmpty ? null : ctrl.play(playList),
          child: BouncingTapWaraper(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SizedBox(
                height: 60,
                width: context.width,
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
                              ? 'liked_song'.tr()
                              : playList.name,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${switch (playList.extraData.type) {
                            PlaylistType.playlist => 'playlist'.tr(context: context),
                            PlaylistType.album => 'album'.tr(context: context)
                          }} - ${playList.songs.length < 2 ? 'num_of_songs'.tr(args: [
                                  '${playList.songs.length}'
                                ]) : 'num_of_song'.tr(args: [
                                  '${playList.songs.length}'
                                ])}',
                          style: context.textTheme.labelMedium?.copyWith(
                            color: context.color.onBackground.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Observer(builder: (context) {
                      final isCurrentPlay =
                          playerController.playableList?.id == playList.id &&
                              playerController.playState == PlayState.playing;
                      return ctrl.loadingList.contains(playList.id)
                          ? const SizedBox.square(
                              dimension: 30,
                              child: CircularProgressIndicator(),
                            )
                          : Icon(
                              isCurrentPlay
                                  ? Icons.pause_circle_filled_rounded
                                  : Icons.play_circle_fill_rounded,
                              size: 40,
                              color: playList.songs.isEmpty
                                  ? context.color.onBackground.withOpacity(0.5)
                                  : context.color.primary,
                            );
                    })
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
