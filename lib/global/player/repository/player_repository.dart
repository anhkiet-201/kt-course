import 'package:kt_course/core/base/repository/base_repository.dart';
import 'package:kt_course/core/model/song/song.dart';

abstract interface class PlayerRepository extends BaseRepository {
  Future<void> countingListen(Song song);
}