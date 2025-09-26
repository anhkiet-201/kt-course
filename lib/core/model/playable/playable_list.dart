import 'package:kt_course/core/model/native_song/native_song.dart';

class PlayableList {
  final List<NativeSong> song;
  final String? cover;
  final String id;
  final String name;
  final PlayableType type;

  PlayableList({
    required this.song,
    this.cover,
    required this.id,
    required this.name,
    this.type = PlayableType.recommended,
  });
}

enum PlayableType {
  recommended,
  playlist;

  String get title => switch(this) {
    recommended => 'recommended',
    playlist => 'playlist'
  };
}