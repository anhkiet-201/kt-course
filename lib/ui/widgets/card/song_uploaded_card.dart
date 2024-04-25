import 'package:flutter/widgets.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/hero_animation_extensions.dart';
import 'package:kt_course/common/extensions/number_extensions.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';

class SongUploadedItem extends StatelessWidget {
  const SongUploadedItem({super.key, required this.song});
  final Song song;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(5),
      height: 100,
      width: context.width -10,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: context.color.background,
          boxShadow: [
            BoxShadow(
              offset: const Offset(1, 1),
              color: context.color.shadow.withOpacity(0.3),
              blurRadius: 1,
              spreadRadius: 1,
            )
          ]),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 1,
              child: SImage(
                url: song.cover,
              ),
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  song.name,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Upload time: ${song.uploadTime.toDateTimeFormat}',
                  style: context.textTheme.labelSmall,
                ),
                Text(
                  'Listen count: ${song.listenCount}',
                  style: context.textTheme.labelSmall,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
