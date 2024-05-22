import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kt_course/core/base/repository/base_repository.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/model/artist/artist.dart';
import 'package:kt_course/core/model/follow/follow.dart';
import 'package:kt_course/core/model/native_follow/native_follow.dart';
import 'package:kt_course/core/model/native_search/native_search.dart';
import 'package:kt_course/core/model/native_sentiment/native_sentiment.dart';
import 'package:kt_course/core/model/native_sentiment_comment/native_sentiment_comment.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/core/model/notification/notification.dart';
import 'package:kt_course/core/model/pay_intent/pay_intent.dart';
import 'package:kt_course/core/model/play_list/play_list.dart';
import 'package:kt_course/core/model/playable/playable_list.dart';
import 'package:kt_course/core/model/report_flag/report_flag.dart';
import 'package:kt_course/core/model/sentiment/sentiment.dart';
import 'package:kt_course/core/model/sentiment_comment/sentiment_comment.dart';
import 'package:kt_course/core/model/sentiment_profile_data/sentiment_profile_data.dart';
import 'package:kt_course/core/model/sentiment_reaction/sentiment_reaction.dart';
import 'package:kt_course/core/model/song/song.dart';
import 'package:kt_course/core/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/core/model/tags_meta_data/tags_meta_data.dart';
import 'package:kt_course/core/model/user/user.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';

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

  Future<void> pushFCMToken(String fcmToken);

  Future<User?> getUserByUID(String uid);

  Stream<DocumentSnapshot<User>> onUserChange();

  Future<void> deleteSong({required Song song});

  Future<FirePagination<Song>> getAllUploadedSongsByUser(
      {CursorType<Song>? cursor, int limit = 20, required User user});

  Future<NativeSearch> search({
    required String keyword,
    int limit = 20,
    Map<String, CursorType>? nativeSearchCursor,
  });

  Future<void> removeSubscription({
    required User user,
  });

  Future<PayIntent> createPayIntent({
    required SubscriptionPlans plans,
  });

  Future<FirePaginationNativeParse<NativeSong, Song>> getListSongByTags({
    required TagsMetaData tag,
    CursorType<Song>? cursor,
    int limit = 20,
  });

  Future<FirePagination<TagsMetaData>> getListHotTags({
    CursorType<TagsMetaData>? curssor,
    int limit = 20,
    required int day,
  });

  Future<List<PlayableList>> getHotTagsSong({int day = 7});

  Future<void> createPlaylist(PlayList playList);

  Future<void> removelaylist(PlayList playList);

  Future<FirePagination<PlayList>> getPlaylistByOwnerId({
    required String ownerId,
    int limit = 20,
    CursorType<PlayList>? cursor,
  });

  Future<PlayList?> getPlaylistById({
    required String id,
  });

  Future<void> addSongToPlaylist({
    required String songId,
    required PlayList playlist,
  });

  Future<void> removeSongFromPlaylist({
    required String songId,
    required PlayList playlist,
  });

  Future<bool> isExistsInPlaylist({
    required String songId,
  });

  Stream<QuerySnapshot<PlayList>> openPlaylistSream();

  Future<PlayableList> getPlayableFromPlaylist({required PlayList playlist});

  Future<List<PlayableList>> getAddedPlaylistMostSongs();

  Future<PlayableList> createPlayablelistWithSingleSong({required Song song});

  Future<void> followById({required String type, required String id});

  Future<void> unFollowById({required Follow follow});

  Future<FirePaginationNativeParse<NativeFollow, Follow>> getFollowerById({
    required String id,
    int limit = 20,
    CursorType<Follow>? cursor,
  });

  Future<FirePaginationNativeParse<NativeFollow, Follow>> getFollowingById({
    required String id,
    int limit = 20,
    CursorType<Follow>? cursor,
  });

  Future<Follow?> checkFollowed({required String id});

  Future<void> markNotificationsAsRead({required Notification notification});

  Stream<QuerySnapshot<Notification>> openNotificationsSream();

  Future<FirePaginationNativeParse<NativeSong, Song>> getSongForPicker({
    String? keyword,
    CursorType<Song>? cursor,
  });

  Future<void> createSentiment({
    required Sentiment sentiment,
  });

  Future<FirePaginationNativeParse<NativeSentiment, Sentiment>> getSentiments({
    CursorType<Sentiment>? cursor,
    int limit = 20,
    required SentimentProfileData profile,
  });

  Future<NativeSong?> getNativeSongById(String id);

  Future<SentimentReaction> addReaction({
    required SentimentProfileData profile,
    required Sentiment sentiment,
  });

  Future<void> removeReaction({
    required SentimentReaction reaction,
    required Sentiment sentiment,
  });

  Future<SentimentReaction?> getSentimentReaction({
    required SentimentProfileData profile,
    required Sentiment sentiment,
  });

  Future<void> addSentimentComment({
    required Sentiment sentiment,
    required SentimentComment comment,
  });

  Future<void> removeSentimentComment({
    required Sentiment sentiment,
    required SentimentComment comment,
  });

  Stream<QuerySnapshot<SentimentComment>> openCommentsStream({
    required Sentiment sentiment,
  });

  Future<NativeSentimentComment> getSentimentComment({
    required SentimentComment comment,
  });

  Future<FirePaginationNativeParse<NativeSentiment, Sentiment>>
      getSentimentsByProfile({
    CursorType<Sentiment>? cursor,
    int limit = 20,
    required SentimentProfileData profileData,
    required Profile profile,
  });

  Future<FirePagination<Song>> getAllUploadedSongsByArtistId({
    CursorType<Song>? cursor,
    int limit = 12,
    required String artistId,
  });

  Future<PlayableList?> getSongWithRecommended({required String songId});

  Future<void> addReport({
    required ReportFlag report,
  });
}
