import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/gen/assets.gen.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/widgets/add_play_list_button/add_play_list_button.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';
import 'package:kt_course/ui/widgets/search_song_list_item/controller/song_list_item_controller.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class SongListItem extends StatelessWidget {
  const SongListItem({super.key, required this.nativeSong});
  final NativeSong nativeSong;

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) => SongListItemController(nativeSong),
      child: const _SongListItem(),
    );
  }
}

class _SongListItem extends StatelessWidget
    with ControllerProvider<SongListItemController>, PlayerControllerProvider {
  const _SongListItem();

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Observer(builder: (context) {
      return IgnorePointer(
        ignoring: ctrl.isLoading,
        child: SButton(
          style: SButtonStyle.wrapItem,
          onPressed: ctrl.play,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.color.background,
              ),
              child: SizedBox(
                height: 50,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: SImage(url: ctrl.nativeSong.song.cover),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            ctrl.nativeSong.song.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${'song'.tr(context: context)} - ${ctrl.nativeSong.artist.name}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    if (ctrl.isLoading)
                      const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      ),
                    if (playerController.currentPlay?.song.id ==
                        ctrl.nativeSong.song.id)
                      Lottie.asset(Assets.lotties.musicWave, width: 20),
                    const SizedBox(
                      width: 16,
                    ),
                    AddToPlayListButton(
                      songId: ctrl.nativeSong.song.id,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
