import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/global/demo_player/demo_player_controller_provider.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';

class SongPickerItem extends StatelessWidget with DemoPlayerControllerProvider {
  const SongPickerItem({
    super.key,
    required this.nativeSong,
  });
  final NativeSong nativeSong;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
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
                  child: SImage(url: nativeSong.song.cover),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      nativeSong.song.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${'song'.tr(context: context)} - ${nativeSong.artist.name}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Observer(builder: (_) {
                if (demoPlayerController.isLoading &&
                    (demoPlayerController.playId ?? '') ==
                        nativeSong.song.id) {
                  return const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),
              SButton(
                expand: false,
                style: SButtonStyle.wrapItem,
                onPressed: () {
                  if (demoPlayerController.isPlaying) {
                    demoPlayerController.stop();
                  } else {
                    demoPlayerController.play(song: nativeSong.song, playId: nativeSong.song.id,);
                  }
                },
                child: Observer(builder: (_) {
                  return Icon(
                    demoPlayerController.isPlaying &&
                            (demoPlayerController.playId ?? '') ==
                                nativeSong.song.id
                        ? Icons.stop_circle_rounded
                        : Icons.play_circle_fill_rounded,
                    color: context.color.primary,
                  );
                }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
