import 'package:flutter/foundation.dart';
import 'package:kt_course/core/services/model/native_song/native_song.dart';

@immutable
abstract interface class PlayerSource {
  int get id => DateTime.now().millisecondsSinceEpoch;
  final List<NativeSong> source;
  const PlayerSource({this.source = const []});
}

class Playlist extends PlayerSource {
  const Playlist({super.source});
}

class SingleSong extends PlayerSource {
  SingleSong(NativeSong song) : super(source: [song]);
}
