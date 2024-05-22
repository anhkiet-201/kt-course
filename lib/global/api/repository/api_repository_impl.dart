import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:kt_course/core/base/exception/api_error.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/artist/artist.dart';
import 'package:kt_course/core/model/device_fcm_token/device_fcm_token.dart';
import 'package:kt_course/core/model/follow/follow.dart';
import 'package:kt_course/core/model/native_follow/native_follow.dart';
import 'package:kt_course/core/model/native_search/native_search.dart';
import 'package:kt_course/core/model/native_sentiment/native_sentiment.dart';
import 'package:kt_course/core/model/native_sentiment_comment/native_sentiment_comment.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/core/model/notification/notification.dart';
import 'package:kt_course/core/model/pay_intent/pay_intent.dart';
import 'package:kt_course/core/model/play_list/play_list.dart';
import 'package:kt_course/core/model/play_list_extra_data/play_list_extra_data.dart';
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
import 'package:kt_course/global/api/repository/api_repository.dart';
import 'package:kt_course/global/auth/auth_repository_provider.dart';
import 'package:kt_course/global/firebase_messaging/firebase_messaging.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';

class ApiRepositoryImpl
    with
        AuthRepositoryProvider,
        FirebaseFireStorageProvider,
        FirebaseFireStoreProvider,
        FirebaseFireFuncProvider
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
    if (authRepository.user == null) {
      throw APIError(messages: ['Error login status!']);
    }
    return fireStore.getAllUploadedSongsByUser(
        user: authRepository.user!, cursor: cursor);
  }

  @override
  Future<List<SubscriptionPlans>> getSubscriptionPlans() =>
      fireStore.getSubscriptionPlans();

  @override
  Future<void> addSongToPlaylist(
      {required String songId, required PlayList playlist}) {
    return fireStore.addSongToPlaylist(songId: songId, playlist: playlist);
  }

  @override
  Future<void> removeSongFromPlaylist(
      {required String songId, required PlayList playlist}) {
    return fireStore.removeSongFromPlaylist(songId: songId, playlist: playlist);
  }

  @override
  Future<PayIntent> createPayIntent({required SubscriptionPlans plans}) {
    if (authRepository.user == null) {
      throw APIError(messages: ['Error login status!']);
    }
    return fireStore.createPayIntent(plans: plans, user: authRepository.user!);
  }

  @override
  Future<void> createPlaylist(PlayList playList) {
    if (authRepository.user == null) {
      throw APIError(messages: ['Error login status!']);
    }
    var ownerId = '';
    if (playList.extraData.type == PlaylistType.album &&
        authRepository.user?.artistId == null) {
      throw APIError(messages: ['Error Artist profile status!']);
    }
    if (playList.extraData.ownerId.isEmpty) {
      ownerId = authRepository.user!.uuid;
    } else {
      ownerId = playList.extraData.ownerId;
    }
    return fireStore.createPlaylist(playList.copyWith(
        extraData: playList.extraData.copyWith(ownerId: ownerId)));
  }

  @override
  Future<void> deleteSong({required Song song}) {
    return fireStore.deleteSong(song: song);
  }

  @override
  Future<FirePagination<Song>> getAllUploadedSongsByUser(
      {CursorType<Song>? cursor, int limit = 20, required User user}) {
    return fireStore.getAllUploadedSongsByUser(
        user: user, cursor: cursor, limit: limit);
  }

  @override
  Future<List<PlayableList>> getHotTagsSong({int day = 7}) {
    return fireStore.getHotTagsSong(day: day);
  }

  @override
  Future<FirePagination<TagsMetaData>> getListHotTags(
      {CursorType<TagsMetaData>? curssor, int limit = 20, required int day}) {
    return fireStore.getListHotTags(day: day, curssor: curssor, limit: limit);
  }

  @override
  Future<FirePaginationNativeParse<NativeSong, Song>> getListSongByTags(
      {required TagsMetaData tag, CursorType<Song>? cursor, int limit = 20}) {
    return fireStore.getListSongByTags(tag: tag, cursor: cursor, limit: limit);
  }

  @override
  Future<PlayList?> getPlaylistById({required String id}) {
    return fireStore.getPlaylistById(id: id);
  }

  @override
  Future<FirePagination<PlayList>> getPlaylistByOwnerId(
      {required String ownerId, int limit = 20, CursorType<PlayList>? cursor}) {
    return fireStore.getPlaylistByOwnerId(
        ownerId: ownerId, cursor: cursor, limit: limit);
  }

  @override
  Future<User?> getUserByUID(String uid) {
    return fireStore.getUserByUID(uid);
  }

  @override
  Stream<DocumentSnapshot<User>> onUserChange() {
    if (authRepository.user == null) {
      throw APIError(messages: ['Error login status!']);
    }
    return fireStore.onUserChange(authRepository.user!.uuid);
  }

  @override
  Future<void> pushFCMToken(String fcmToken) async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    DeviceFcmToken? deviceFcmToken;

    /// Handle Android device information
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceFcmToken = DeviceFcmToken(
          deviceId: androidInfo.id,
          deviceName: androidInfo.model,
          token: fcmToken);
    }

    /// TODO: Implement for iOS - handle device information retrieval and token storage

    /// Check if deviceFcmToken was created (null for non-Android)
    if (deviceFcmToken == null) return;

    try {
      /// Attempt to push the FCM token to Firestore (implementation assumed)
      await fireStore.pushFCMToken(deviceFcmToken: deviceFcmToken);
    } catch (error) {
      /// Log and display an error message if pushing the token fails
      log.e(error);
    }
  }

  @override
  Future<void> removeSubscription({required User user}) {
    if (authRepository.user == null) {
      throw APIError(messages: ['Error login status!']);
    }
    return fireStore.removeSubscription(user: authRepository.user!);
  }

  @override
  Future<NativeSearch> search(
      {required String keyword,
      int limit = 20,
      Map<String, CursorType>? nativeSearchCursor}) {
    return fireStore.search(
        keyword: keyword, nativeSearchCursor: nativeSearchCursor, limit: limit);
  }

  @override
  Future<bool> isExistsInPlaylist({required String songId}) {
    if (authRepository.user == null) {
      throw APIError(messages: ['Error login status!']);
    }
    return fireStore.isExistsInPlaylist(
        songId: songId, user: authRepository.user!);
  }

  @override
  Stream<QuerySnapshot<PlayList>> openPlaylistSream() {
    if (authRepository.user == null) {
      throw APIError(messages: ['Error login status!']);
    }
    return fireStore.openPlaylistSream(authRepository.user!.uuid);
  }

  @override
  Future<PlayableList> getPlayableFromPlaylist({required PlayList playlist}) =>
      fireStore.getPlayableFromPlaylist(playlist: playlist);

  @override
  Future<List<PlayableList>> getAddedPlaylistMostSongs() =>
      fireStore.getAddedPlaylistMostSongs();

  @override
  Future<void> removelaylist(PlayList playList) =>
      fireStore.removelaylist(playList);

  @override
  Future<PlayableList> createPlayablelistWithSingleSong({required Song song}) =>
      fireStore.createPlayablelistWithSingleSong(song: song);

  @override
  Future<void> followById({required String type, required String id}) async {
    await func.followById(type: type, id: id);
    await FCMController.instance.subcribe(id);
  }

  @override
  Future<void> unFollowById({required Follow follow}) async {
    await func.unFollowById(type: follow.type.name, id: follow.id);
    await FCMController.instance.unSubcribe(follow.followId);
  }

  @override
  Future<FirePaginationNativeParse<NativeFollow, Follow>> getFollowerById({
    required String id,
    int limit = 20,
    CursorType<Follow>? cursor,
  }) =>
      fireStore.getFollowerById(id: id);

  @override
  Future<FirePaginationNativeParse<NativeFollow, Follow>> getFollowingById({
    required String id,
    int limit = 20,
    CursorType<Follow>? cursor,
  }) =>
      fireStore.getFollowingById(id: id);

  @override
  Future<Follow?> checkFollowed({required String id}) async {
    final user = authRepository.user;
    if (user == null) return null;
    try {
      return fireStore.checkFollowed(user: user, followId: id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> markNotificationsAsRead({required Notification notification}) =>
      func.markNotificationsAsRead(id: notification.id);

  @override
  Stream<QuerySnapshot<Notification>> openNotificationsSream() {
    if (authRepository.user == null) {
      throw APIError(messages: ['Login status errro']);
    }
    return fireStore.openNotificationsSream(authRepository.user!.uuid);
  }

  @override
  Future<FirePaginationNativeParse<NativeSong, Song>> getSongForPicker(
          {String? keyword, CursorType<Song>? cursor}) =>
      fireStore.getSongForPicker(keyword: keyword, cursor: cursor);

  @override
  Future<void> createSentiment({required Sentiment sentiment}) =>
      fireStore.createSentiment(sentiment: sentiment);

  @override
  Future<FirePaginationNativeParse<NativeSentiment, Sentiment>> getSentiments({
    CursorType<Sentiment>? cursor,
    int limit = 20,
    required SentimentProfileData profile,
  }) =>
      fireStore.getSentiments(
        cursor: cursor,
        limit: limit,
        profileData: profile,
      );

  @override
  Future<NativeSong?> getNativeSongById(String id) =>
      fireStore.getNativeSongById(id);

  @override
  Future<SentimentReaction> addReaction({
    required SentimentProfileData profile,
    required Sentiment sentiment,
  }) {
    return fireStore.addReaction(profile: profile, sentiment: sentiment);
  }

  @override
  Future<SentimentReaction?> getSentimentReaction({
    required SentimentProfileData profile,
    required Sentiment sentiment,
  }) =>
      fireStore.getSentimentReaction(
        profile: profile,
        sentiment: sentiment,
      );

  @override
  Future<void> removeReaction({
    required SentimentReaction reaction,
    required Sentiment sentiment,
  }) =>
      fireStore.removeReaction(
        reaction: reaction,
        sentiment: sentiment,
      );

  @override
  Future<void> addSentimentComment({
    required Sentiment sentiment,
    required SentimentComment comment,
  }) =>
      fireStore.addSentimentComment(
        sentiment: sentiment,
        comment: comment,
      );

  @override
  Future<NativeSentimentComment> getSentimentComment({
    required SentimentComment comment,
  }) =>
      fireStore.getSentimentComment(comment: comment);

  @override
  Stream<QuerySnapshot<SentimentComment>> openCommentsStream({
    required Sentiment sentiment,
  }) =>
      fireStore.openCommentsStream(sentiment: sentiment);

  @override
  Future<void> removeSentimentComment({
    required Sentiment sentiment,
    required SentimentComment comment,
  }) =>
      fireStore.removeSentimentComment(
        sentiment: sentiment,
        comment: comment,
      );

  @override
  Future<FirePaginationNativeParse<NativeSentiment, Sentiment>>
      getSentimentsByProfile({
    CursorType<Sentiment>? cursor,
    int limit = 20,
    required SentimentProfileData profileData,
    required Profile profile,
  }) =>
          fireStore.getSentimentsByProfile(
            profileData: profileData,
            profile: profile,
            limit: limit,
            cursor: cursor,
          );

  @override
  Future<FirePagination<Song>> getAllUploadedSongsByArtistId({
    CursorType<Song>? cursor,
    int limit = 12,
    required String artistId,
  }) =>
      fireStore.getAllUploadedSongsByArtistId(
        artistId: artistId,
        cursor: cursor,
        limit: limit,
      );

  @override
  Future<PlayableList?> getSongWithRecommended({required String songId}) =>
      fireStore.getSongWithRecommended(songId: songId);

  @override
  Future<void> addReport({
    required ReportFlag report,
  }) =>
      fireStore.addReport(report: report);
}
