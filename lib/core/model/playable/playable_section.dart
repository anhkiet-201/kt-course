import 'package:kt_course/core/model/playable/playable_list.dart';

class PlayableSection {
  final String title;
  final List<PlayableList> playableList;
  const PlayableSection({
    required this.title,
    required this.playableList
  });
}