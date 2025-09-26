import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/model/song/song.dart';
import 'package:kt_course/global/player/repository/player_repository.dart';

class PlayerRepositoryImpl with FirebaseFireFuncProvider implements PlayerRepository {
  @override
  Future<void> countingListen(Song song) => func.onPlaySongWithId(song.id);
}