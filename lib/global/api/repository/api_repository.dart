import 'package:kt_course/core/base/repository/base_repository.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/services/model/artist/artist.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';

abstract interface class ApiRepository extends BaseRepository {
  Future<void> registerAsArtist({required Artist artist});

  Future<void> unRegisterAsArtist();

  Future<Artist?> getArtistProfileById({required String id});

  Future<void> uploadSong({required Song song});

  Future<FirePagination<Song>> getAllUploadedSongs({
    CursorType<Song>? cursor,
    int limit = 20,
  });

  Future<List<SubscriptionPlans>> getSubscriptionPlans();
}