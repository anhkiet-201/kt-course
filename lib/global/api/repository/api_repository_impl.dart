import 'package:kt_course/core/base/exception/api_error.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/services/model/artist/artist.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/global/api/repository/api_repository.dart';
import 'package:kt_course/global/auth/auth_repository_provider.dart';

class ApiRepositoryImpl
    with
        AuthRepositoryProvider,
        FirebaseFireStorageProvider,
        FirebaseFireStoreProvider
    implements ApiRepository {
  @override
  Future<void> registerAsArtist({required Artist artist}) async {
    final user = authRepository.user;
    if (user == null) {
      throw APIError(messages: ['Something is wrong']);
    }
    await fireStore.registerAsArtist(
      artist: artist,
      user: user,
    );
  }

  @override
  Future<void> unRegisterAsArtist() async {
    final user = authRepository.user;
    if (user == null) {
      throw APIError(messages: ['Something is wrong']);
    }
    await fireStore.unRegisterAsArtist(
      user: user,
    );
  }

  @override
  Future<Artist?> getArtistProfileById({required String id}) =>
      fireStore.getArtistProfileById(id: id);

  @override
  Future<void> uploadSong({required Song song}) => fireStore.uploadSong(
      song: song.copyWith(artistId: authRepository.user?.artistId ?? ''));

  @override
  Future<FirePagination<Song>> getAllUploadedSongs({
    CursorType<Song>? cursor,
    int limit = 20,
  }) async {
    if(authRepository.user == null) {
      throw APIError(messages: ['Error login status!']);
    }
    return fireStore.getAllUploadedSongsByUser(user: authRepository.user!, cursor: cursor);
  }

  @override
  Future<List<SubscriptionPlans>> getSubscriptionPlans() => fireStore.getSubscriptionPlans();
}
