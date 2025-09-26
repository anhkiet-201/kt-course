import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/hero_animation_extensions.dart';
import 'package:kt_course/core/model/playable/playable_list.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';

class PlayListCard extends StatelessWidget {
  const PlayListCard(this._playableList, {super.key, this.typeIndex});
  final PlayableList _playableList;
  final int? typeIndex;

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
          ).heroTag('song_background${_playableList.id}${typeIndex ?? ''}'),
          SizedBox.square(
            dimension: 170,
            child: SImage(
              url: _playableList.cover,
            ).heroTag('song_cover${_playableList.id}${typeIndex ?? ''}'),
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
                              _playableList.id.hashCode % Colors.primaries.length],
                        ),
                        child: const SizedBox(
                          height: 25,
                          width: 5,
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _playableList.type.title.tr(),
                            style: context.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.black12,
                              borderRadius: BorderRadius.circular(2)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                              child: Text(
                                _playableList.name,
                                style: context.textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ).heroTag('song_name-${_playableList.id}${typeIndex ?? ''}'),
                            ),
                          )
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
                          .primaries[
                          _playableList.id.hashCode % Colors.primaries.length],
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
