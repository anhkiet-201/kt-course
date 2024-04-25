import 'dart:math';

import 'package:flutter/material.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/hero_animation_extensions.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';

class PlayListCard extends StatelessWidget {
  const PlayListCard(this.song, {super.key});
  final Song song;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: Stack(
        children: [
          SizedBox.square(
            dimension: 170,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Color.lerp(context.color.background, Colors.black, 0.1),
              ),
            ),
          ).heroTag('song_background${song.id}'),
          SizedBox.square(
            dimension: 170,
            child: SImage(
              url: song.cover,
            ).heroTag('song_cover${song.id}'),
          ),
          SizedBox(
            width: 170,
            height: 170,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: Colors.black38,
              ),
              child: Column(
                children: [
                  const Spacer(),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.primaries[
                              song.uploadTime % Colors.primaries.length],
                        ),
                        child: const SizedBox(
                          height: 20,
                          width: 5,
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Text(
                          //   'Tuyển tập nhạc',
                          //   style: context.textTheme.titleMedium
                          //       ?.copyWith(fontWeight: FontWeight.bold),
                          // ),
                          Text(
                            song.name,
                            style: context.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ).heroTag('song_name-${song.name}')
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors
                          .primaries[song.uploadTime % Colors.primaries.length],
                    ),
                    child: const SizedBox(
                      height: 5,
                      width: double.infinity,
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
