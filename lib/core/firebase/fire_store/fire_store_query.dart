import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart';
import 'package:kt_course/common/app_config.dart';
import 'package:kt_course/core/base/exception/api_error.dart';
import 'package:kt_course/core/firebase/extensions/fire_store_extensions.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/artist/artist.dart';
import 'package:kt_course/core/model/follow/follow.dart';
import 'package:kt_course/core/model/native_follow/native_follow.dart';
import 'package:kt_course/core/model/native_profile/native_profile.dart';
import 'package:kt_course/core/model/native_search/native_search.dart';
import 'package:kt_course/core/model/native_sentiment/native_sentiment.dart';
import 'package:kt_course/core/model/native_sentiment_comment/native_sentiment_comment.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/core/model/notification/notification.dart';
import 'package:kt_course/core/model/pay_intent/pay_intent.dart';
import 'package:kt_course/core/model/device_fcm_token/device_fcm_token.dart';
import 'package:kt_course/core/model/play_list/play_list.dart';
import 'package:kt_course/core/model/playable/playable_list.dart';
import 'package:kt_course/core/model/report_flag/report_flag.dart';
import 'package:kt_course/core/model/sentiment/sentiment.dart';
import 'package:kt_course/core/model/sentiment_comment/sentiment_comment.dart';
import 'package:kt_course/core/model/sentiment_profile_data/sentiment_profile_data.dart';
import 'package:kt_course/core/model/sentiment_reaction/sentiment_reaction.dart';
import 'package:kt_course/core/model/song/song.dart';
import 'package:kt_course/core/model/song_meta_data/song_meta_data.dart';
import 'package:kt_course/core/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/core/model/tags_meta_data/tags_meta_data.dart';
import 'package:kt_course/core/model/user/user.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';
import 'package:uuid/v8.dart';

part 'fire_store_path.dart';
part 'song_and_query.dart';

class FirebaseFireStoreQuery
    with FirebaseFireStorageProvider, FirebaseAuthProvider {
  FirebaseFirestore get _fireStore => FirebaseFirestore.instance;
  final _paymentIntents = '${AppConfig.stripeHost}payment_intents';
  final _headers = {
    'Authorization': 'Bearer ${AppConfig.stripeSecretKey}',
    'Content-Type': 'application/x-www-form-urlencoded'
  };

  /// Use for add new or update user data
  Future<void> addUser(User user) async {
    await call(() =>
        _userCollection.doc(user.uuid).set(user, SetOptions(merge: true)));
  }

  Future<void> pushFCMToken({required DeviceFcmToken deviceFcmToken}) async {
    if (auth.currentUser == null) return;
    await call(() => _userCollection
        .doc(auth.currentUser!.uid)
        .collection('fcm_tokens')
        .doc(deviceFcmToken.deviceId)
        .set(deviceFcmToken.toJson()));
  }

  Future<User?> getUserByUID(String uid) async {
    return await call(() => _userCollection.doc(uid).getOne);
  }

  Stream<DocumentSnapshot<User>> onUserChange(String uuid) =>
      _userCollection.doc(uuid).snapshots().asBroadcastStream();

  Future<void> registerAsArtist(
      {required Artist artist, required User user}) async {
    final art = artist.copyWith(uid: user.uuid);
    await call(() => _fireStore.runTransaction((transaction) async {
          transaction.update(_userCollection.doc(user.uuid),
              user.copyWith(artistId: art.id).toJson());
          transaction.set(_artistCollection.doc(art.id), art);
        }));
  }

  Future<void> unRegisterAsArtist({required User user}) async {
    await call(() => addUser(user.copyWith(artistId: null)));
    await call(() => _artistCollection.doc(user.artistId).delete());
  }

  Future<Artist?> getArtistProfileById({required String id}) async =>
      call(() => _artistCollection.doc(id).getOne);

  Future<void> uploadSong({required Song song}) async {
    await call(() => _songCollection.doc(song.id).set(song));
  }

  Future<void> deleteSong({required Song song}) async {
    await call(() async {
      await storage.deleteByUrl(url: song.url);
      await _songCollection.doc(song.id).delete();
    });
  }

  Future<FirePagination<Song>> getAllUploadedSongsByUser({
    CursorType<Song>? cursor,
    int limit = 12,
    required User user,
  }) async {
    return getAllUploadedSongsByArtistId(
        limit: limit, cursor: cursor, artistId: user.artistId ?? '');
  }

  Future<FirePagination<Song>> getAllUploadedSongsByArtistId({
    CursorType<Song>? cursor,
    int limit = 12,
    required String artistId,
  }) async {
    return await _songCollection
        .where('artistId', isEqualTo: artistId)
        .orderBy('uploadTime', descending: true)
        .getPagination(
          cursor: cursor,
          limit: limit,
        );
  }

  Future<NativeSong?> _getNativeSong({required Song song}) async {
    final artistData = await getArtistProfileById(id: song.artistId);
    if (artistData == null) return null;
    return NativeSong(
      song: song,
      artist: artistData,
    );
  }

  // Future<FirePaginationNativeParse<NativeSong, Song>> getSongByCondition({
  //   required SongCondition condition,
  //   CursorType<Song>? cursor,
  // }) async {
  //   const limit = 20;
  //   final query = switch (condition) {
  //     SongCondition.latest =>
  //       _songCollection.orderBy('uploadTime', descending: true),
  //     SongCondition.mostLike =>
  //       _songCollection.orderBy('uploadTime', descending: true),
  //     SongCondition.mostViews =>
  //       _songCollection.orderBy('listenCount', descending: true),
  //   };
  //   final songData = await query.getPagination(
  //     cursor: cursor,
  //     limit: limit,
  //   );
  //   final nativeSongs = <NativeSong>[];
  //   for (var element in songData.data) {
  //     final nvSong = await _getNativeSong(song: element);
  //     if (nvSong != null) {
  //       nativeSongs.add(nvSong);
  //     }
  //   }
  //   return FirePaginationNativeParse(
  //       cursor: songData.cursor, data: nativeSongs);
  // }

  Future<FirePaginationNativeParse<NativeSong, Song>> searchSong({
    required String keyword,
    CursorType<Song>? cursor,
    int limit = 10,
  }) async {
    final songs = await call(() => _songCollection
        .where('name', isGreaterThanOrEqualTo: keyword)
        .where('name', isLessThanOrEqualTo: '$keyword\uf8ff')
        .orderBy('name')
        .orderBy('uploadTime', descending: true)
        .getPagination(
          limit: limit,
          cursor: cursor,
        ));
    final parsedNativeSong = <NativeSong>[];
    for (var song in songs.data) {
      final nativeSong = await _getNativeSong(song: song);
      if (nativeSong != null) {
        parsedNativeSong.add(nativeSong);
      }
    }
    return FirePaginationNativeParse(
      cursor: songs.cursor,
      data: parsedNativeSong,
    );
  }

  Future<FirePaginationNativeParse<NativeSong, Song>> searchSongWithTags({
    required List<String> tags,
    CursorType<Song>? cursor,
    int limit = 10,
  }) async {
    final songs = await call(() => _songCollection
        .where('tags', arrayContainsAny: tags.isEmpty ? null : tags)
        .orderBy('name')
        .orderBy('uploadTime', descending: true)
        .getPagination(
          limit: limit,
          cursor: cursor,
        ));
    final parsedNativeSong = <NativeSong>[];
    for (var song in songs.data) {
      final nativeSong = await _getNativeSong(song: song);
      if (nativeSong != null) {
        parsedNativeSong.add(nativeSong);
      }
    }
    return FirePaginationNativeParse(
      cursor: songs.cursor,
      data: parsedNativeSong,
    );
  }

  Future<FirePagination<Artist>> searchArtist({
    required String keyword,
    CursorType<Artist>? cursor,
    int limit = 10,
  }) =>
      call(() => _artistCollection
          .where('name', isGreaterThanOrEqualTo: keyword)
          .where('name', isLessThanOrEqualTo: '$keyword\uf8ff')
          .orderBy('name', descending: true)
          .getPagination(
            limit: limit,
            cursor: cursor,
          ));

  Future<FirePagination<User>> searchUser({
    required String keyword,
    CursorType<User>? cursor,
    int limit = 10,
  }) =>
      call(() => _userCollection
          .where('name', isGreaterThanOrEqualTo: keyword)
          .where('name', isLessThanOrEqualTo: '$keyword\uf8ff')
          .orderBy('name', descending: true)
          .getPagination(
            limit: limit,
            cursor: cursor,
          ));

  Future<NativeSearch> search({
    required String keyword,
    int limit = 20,
    Map<String, CursorType>? nativeSearchCursor,
  }) async {
    FirePaginationNativeParse<NativeSong, Song>? paginationSong;
    FirePagination<Artist>? paginationArtist;
    FirePagination<User>? paginationUser;
    if (nativeSearchCursor == null) {
      if (keyword.trim().startsWith('#')) {
        paginationSong = await searchSongWithTags(
            tags: keyword.trim().split('#').map((e) => e.trim()).toList());
      } else {
        paginationSong = await searchSong(keyword: keyword, limit: limit);
        paginationArtist = await searchArtist(keyword: keyword, limit: limit);
        paginationUser = await searchUser(keyword: keyword, limit: limit);
      }
    } else {
      for (var cursor in nativeSearchCursor.entries) {
        switch (cursor.key) {
          case 'Song':
            if (keyword.trim().startsWith('#')) {
              paginationSong = await searchSongWithTags(
                  tags: keyword.trim().split('#').map((e) => e.trim()).toList(),
                  limit: limit,
                  cursor: cursor.value as QueryDocumentSnapshot<Song>?);
            } else {
              paginationSong = await searchSong(
                  keyword: keyword,
                  limit: limit,
                  cursor: cursor.value as QueryDocumentSnapshot<Song>?);
            }
            break;
          case 'Artist':
            if (keyword.trim().startsWith('#')) break;
            paginationArtist = await searchArtist(
                keyword: keyword,
                limit: limit,
                cursor: cursor.value as QueryDocumentSnapshot<Artist>?);
            break;
          case 'User':
            if (keyword.trim().startsWith('#')) break;
            paginationUser = await searchUser(
                keyword: keyword,
                limit: limit,
                cursor: cursor as QueryDocumentSnapshot<User>?);
            break;
        }
      }
    }
    return NativeSearch(
      paginationSong: paginationSong,
      paginationArtist: paginationArtist,
      paginationUser: paginationUser,
    );
  }

  Future<List<SubscriptionPlans>> getSubscriptionPlans() async {
    return call(() => _plansCollection.getList());
  }

  Future<void> removeSubscription({
    required User user,
  }) async {
    await addUser(user.copyWith(subscription: null));
  }

  Future<PayIntent?> getPayIntentBySecrect({
    required String id,
    required User user,
  }) async {
    final data = await _userCollection
        .doc(user.uuid)
        .collection('payments')
        .doc(id)
        .getOne;
    return data != null ? PayIntent.fromJson(data) : null;
  }

  Future<PayIntent> createPayIntent({
    required SubscriptionPlans plans,
    required User user,
  }) async {
    try {
      final response = await post(
        Uri.parse(_paymentIntents),
        headers: _headers,
        body: {
          'amount': '${plans.price}',
          'currency': plans.currency,
          'customer': user.stripeId,
          'receipt_email': user.email,
          'description': plans.id,
        },
      );
      log.d(response.body);
      throwIf((response.statusCode) >= 400,
          APIError(messages: ['Some error from payment!']));
      return PayIntent.fromJson(json.decode(response.body));
    } catch (e) {
      log.e(e);
      throw APIError(messages: ['Some error from payment!']);
    }
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> onPaymentStatusChnage({
    required User user,
    required String paymentId,
  }) =>
      _userCollection
          .doc(user.uuid)
          .collection('payments')
          .doc(paymentId)
          .snapshots()
          .asBroadcastStream();

  Future<FirePaginationNativeParse<NativeSong, Song>> getListSongByTags({
    required TagsMetaData tag,
    CursorType<Song>? cursor,
    int limit = 20,
  }) async {
    final songData = await _songUpdatedByTagsSince(tag).getPagination(
      cursor: cursor,
      limit: limit,
    );
    final nativeSongs = <NativeSong>[];
    for (var element in songData.data) {
      final nvSong = await _getNativeSong(song: element);
      if (nvSong != null) {
        nativeSongs.add(nvSong);
      }
    }
    return FirePaginationNativeParse(
        cursor: songData.cursor, data: nativeSongs);
  }

  Future<FirePagination<TagsMetaData>> getListHotTags({
    CursorType<TagsMetaData>? curssor,
    int limit = 20,
    required int day,
  }) {
    return call(
      () => _tagsUpdatedSince(day: day).getPagination(
        limit: limit,
        cursor: curssor,
      ),
    );
  }

  Future<List<PlayableList>> getHotTagsSong({int day = 7}) async {
    final listTags = (await getListHotTags(day: day)).data;
    final playableList = <PlayableList>[];
    for (var tag in listTags) {
      final data = (await getListSongByTags(tag: tag)).data;
      if (data.isEmpty) {
        continue;
      }
      playableList.add(
        PlayableList(
          id: '${tag.name}_hot_tags',
          name: '#${tag.name}',
          song: data,
          cover: data
              .firstWhere((element) => element.song.cover != null)
              .song
              .cover,
        ),
      );
    }
    return playableList;
  }

  Future<Song?> getSongById({required String songId}) async {
    return call(() => _songCollection.doc(songId).getOne);
  }

  Future<PlayableList?> getSongWithRecommended({required String songId}) async {
    final song = await getSongById(songId: songId);
    if (song == null) return null;
    final recommended = await _getRecommendedSongs(song: song);
    final nativesongs = <NativeSong>[];
    for (var parsedSong in [song, ...recommended.data]) {
      final nativeS = await _getNativeSong(song: parsedSong);
      if (nativeS != null) {
        nativesongs.add(nativeS);
      }
    }
    return PlayableList(
      song: nativesongs,
      id: '${song.id}_shared_song',
      cover: nativesongs
          .firstWhere((element) => element.song.cover != null)
          .song
          .cover,
      name: nativesongs.first.song.name,
    );
  }

  Future<List<PlayableList>> getAddedPlaylistMostSongs() async {
    final songMetaDatas =
        (await _songsMetaDataAddedMostSince(day: 7).getPagination(limit: 20));
    final playableLists = <PlayableList>[];
    for (var metaData in songMetaDatas.data) {
      final song = (await _songFromMetaDat(metaData));
      final songs = <Song>[];
      if (song != null) {
        songs.add(song);
        final recommended = await _getRecommendedSongs(song: song);
        if (recommended.data.isNotEmpty) {
          songs.addAll(recommended.data);
        }
      }
      final nativesongs = <NativeSong>[];
      for (var parsedSong in songs) {
        final nativeS = await _getNativeSong(song: parsedSong);
        if (nativeS != null) {
          nativesongs.add(nativeS);
        }
      }
      if (nativesongs.isNotEmpty) {
        playableLists.add(
          PlayableList(
            song: nativesongs,
            id: '${metaData.songId}_added_most',
            cover: nativesongs
                .firstWhere((element) => element.song.cover != null)
                .song
                .cover,
            name: nativesongs.first.song.name,
          ),
        );
      }
    }
    return playableLists;
  }

  Future<void> createPlaylist(PlayList playList) => call(
        () => _playlistCollection.doc(playList.id).add(playList),
      );

  Future<void> removelaylist(PlayList playList) =>
      call(() => _playlistCollection.doc(playList.id).delete());

  Future<FirePagination<PlayList>> getPlaylistByOwnerId({
    required String ownerId,
    int limit = 20,
    CursorType<PlayList>? cursor,
  }) {
    return call(
      () => _playlistCollection
          .where('extraData.ownerId', isEqualTo: ownerId)
          .getPagination(
            limit: limit,
            cursor: cursor,
          ),
    );
  }

  Future<PlayList?> getPlaylistById({
    required String id,
  }) =>
      call(() => _playlistCollection.doc(id).getOne);

  Future<void> addSongToPlaylist({
    required String songId,
    required PlayList playlist,
  }) =>
      call(
        () => _playlistCollection.doc(playlist.id).add(
              playlist.copyWith(
                  songs: playlist.songs.map((e) => e).toList()..add(songId),
                  extraData: playlist.extraData.copyWith(
                    updatedAt: DateTime.now().millisecondsSinceEpoch,
                  )),
            ),
      );

  Future<void> removeSongFromPlaylist({
    required String songId,
    required PlayList playlist,
  }) =>
      call(
        () => _playlistCollection.doc(playlist.id).add(
              playlist.copyWith(
                  songs: playlist.songs.map((e) => e).toList()..remove(songId),
                  extraData: playlist.extraData.copyWith(
                    updatedAt: DateTime.now().millisecondsSinceEpoch,
                  )),
            ),
      );

  Stream<QuerySnapshot<PlayList>> openPlaylistSream(String uuid) =>
      _playlistCollection
          .where('extraData.ownerId', isEqualTo: uuid)
          .snapshots();

  Future<bool> isExistsInPlaylist({
    required String songId,
    required User user,
  }) async {
    return call(() async => (await _playlistCollection
            .where('extraData.ownerId', isEqualTo: user.uuid)
            .where('songs', arrayContains: songId)
            .orderBy('songs')
            .getPagination(limit: 1))
        .data
        .isNotEmpty);
  }

  Future<PlayableList> getPlayableFromPlaylist(
      {required PlayList playlist}) async {
    return call(() async {
      final data = (await _songCollection
              .where('id', whereIn: playlist.songs)
              .getPagination(limit: null))
          .data;
      final nativeSongs = <NativeSong>[];
      for (var song in data) {
        final ntSong = await _getNativeSong(song: song);
        if (ntSong != null) {
          nativeSongs.add(ntSong);
        }
      }
      return PlayableList(
        id: playlist.id,
        name: playlist.name == auth.currentUser?.uid
            ? 'liked_song'
            : playlist.name,
        song: nativeSongs,
        type: PlayableType.playlist,
        cover: playlist.avatarPlaylist ??
            nativeSongs
                .firstWhere((element) => element.song.cover != null)
                .song
                .cover,
      );
    });
  }

  Future<PlayableList> createPlayablelistWithSingleSong(
      {required Song song}) async {
    final data = await _getRecommendedSongs(song: song);
    final songs = <Song>[song, ...data.data];
    final nativeSongs = <NativeSong>[];
    for (var song in songs) {
      final ntSong = await _getNativeSong(song: song);
      if (ntSong != null) {
        nativeSongs.add(ntSong);
      }
    }
    return PlayableList(
        song: nativeSongs,
        id: '${song.id}_single_song',
        name: '${song.name} ...',
        cover: song.cover);
  }

  Future<FirePaginationNativeParse<NativeFollow, Follow>> getFollowerById({
    required String id,
    int limit = 20,
    CursorType<Follow>? cursor,
  }) async {
    final follows = await call(
      () => _followCollection.where('followId', isEqualTo: id).getPagination(
            limit: limit,
            cursor: cursor,
          ),
    );
    final nativeFollows = <NativeFollow>[];
    for (var follow in follows.data) {
      NativeProfile profile;
      if (follow.type == FollowType.user) {
        final user = await getUserByUID(follow.uid);
        if (user == null) {
          continue;
        }
        profile = UserNativeProfile(data: user);
      } else {
        final artist = await getArtistProfileById(id: follow.id);
        if (artist == null) {
          continue;
        }
        profile = ArtistNativeProfile(data: artist);
      }
      nativeFollows.add(NativeFollow(
        follow: follow,
        followProfile: profile,
      ));
    }
    return FirePaginationNativeParse(
      cursor: cursor,
      data: nativeFollows,
    );
  }

  Future<FirePaginationNativeParse<NativeFollow, Follow>> getFollowingById({
    required String id,
    int limit = 20,
    CursorType<Follow>? cursor,
  }) async {
    final follows = await call(
      () => _followCollection.where('uid', isEqualTo: id).getPagination(
            limit: limit,
            cursor: cursor,
          ),
    );
    final nativeFollows = <NativeFollow>[];
    for (var follow in follows.data) {
      NativeProfile profile;
      if (follow.type == FollowType.user) {
        final user = await getUserByUID(follow.uid);
        if (user == null) {
          continue;
        }
        profile = UserNativeProfile(data: user);
      } else {
        final artist = await getArtistProfileById(id: follow.id);
        if (artist == null) {
          continue;
        }
        profile = ArtistNativeProfile(data: artist);
      }
      nativeFollows.add(NativeFollow(
        follow: follow,
        followProfile: profile,
      ));
    }
    return FirePaginationNativeParse(
      cursor: cursor,
      data: nativeFollows,
    );
  }

  Future<Follow?> checkFollowed({
    required User user,
    required String followId,
  }) async {
    final data = await call(() => _followCollection
        .where('followId', isEqualTo: followId)
        .where('uid', isEqualTo: user.uuid)
        .getList(limit: 1));
    return data.isEmpty ? null : data.first;
  }

  Stream<QuerySnapshot<Notification>> openNotificationsSream(String uuid) =>
      _userCollection
          .doc(uuid)
          .collection('notifications')
          .withConverter<Notification>(
            fromFirestore: (snapshot, _) =>
                Notification.fromJson(snapshot.data()!),
            toFirestore: (notification, _) => notification.toJson(),
          )
          .orderBy(
            'time',
            descending: true,
          )
          .snapshots();

  Future<FirePaginationNativeParse<NativeSong, Song>> getSongForPicker({
    String? keyword,
    CursorType<Song>? cursor,
  }) async {
    final query = (keyword?.isEmpty ?? true)
        ? _songCollection.orderBy('listenCount', descending: true)
        : _songCollection
            .where('name', isGreaterThanOrEqualTo: keyword)
            .where('name', isLessThanOrEqualTo: '$keyword\uf8ff')
            .orderBy('name')
            .orderBy('listenCount', descending: true);
    final songs = await call(() => query.getPagination(cursor: cursor));
    final nativeS = <NativeSong>[];
    for (var song in songs.data) {
      final nats = await _getNativeSong(song: song);
      if (nats == null) {
        continue;
      }
      nativeS.add(nats);
    }
    return FirePaginationNativeParse(cursor: songs.cursor, data: nativeS);
  }

  Future<void> createSentiment({
    required Sentiment sentiment,
  }) {
    return call(() => _sentimentCollection.doc(sentiment.id).add(sentiment));
  }

  Future<FirePaginationNativeParse<NativeSentiment, Sentiment>> getSentiments({
    CursorType<Sentiment>? cursor,
    int limit = 20,
    required SentimentProfileData profileData,
  }) async {
    final sentiments = await call(() => _sentimentCollection
        .orderBy(
          'meta_data.created_at',
          descending: true,
        )
        .getPagination(
          cursor: cursor,
          limit: limit,
        ));
    final nativeSentiment = <NativeSentiment>[];
    for (var sentiment in sentiments.data) {
      NativeProfile profile =
          await getNativeProfile(profile: sentiment.profile);
      final reaction = await getSentimentReaction(
        profile: profileData,
        sentiment: sentiment,
      );

      nativeSentiment.add(NativeSentiment(
        sentiment: sentiment,
        profile: profile,
        reaction: reaction,
      ));
    }
    return FirePaginationNativeParse(
        cursor: sentiments.cursor, data: nativeSentiment);
  }

  Future<FirePaginationNativeParse<NativeSentiment, Sentiment>>
      getSentimentsByProfile({
    CursorType<Sentiment>? cursor,
    int limit = 20,
    required SentimentProfileData profileData,
    required Profile profile,
  }) async {
    final profileId = switch (profile) {
      CurrentUserProfile _ => auth.currentUser?.uid ?? '',
      ArtistProfile artistProfile => artistProfile.artist.id,
      UserProfile userProfile => userProfile.user.uuid,
      UserProfileByUID userProfileByUID => userProfileByUID.uid,
      _ => ''
    };
    final sentiments = await call(() => _sentimentCollection
        .where(
          'profile.profileId',
          isEqualTo: profileId,
        )
        .orderBy(
          'meta_data.created_at',
          descending: true,
        )
        .getPagination(
          cursor: cursor,
          limit: limit,
        ));
    final nativeSentiment = <NativeSentiment>[];
    for (var sentiment in sentiments.data) {
      NativeProfile profile =
          await getNativeProfile(profile: sentiment.profile);
      final reaction = await getSentimentReaction(
        profile: profileData,
        sentiment: sentiment,
      );
      nativeSentiment.add(NativeSentiment(
        sentiment: sentiment,
        profile: profile,
        reaction: reaction,
      ));
    }
    return FirePaginationNativeParse(
        cursor: sentiments.cursor, data: nativeSentiment);
  }

  Future<NativeProfile> getNativeProfile(
      {required SentimentProfileData profile}) async {
    switch (profile.type) {
      case SentimentProfileType.user:
        final user = await getUserByUID(profile.profileId);
        if (user == null) {
          return const ErrorNativeProfile();
        }
        return UserNativeProfile(data: user);
      case SentimentProfileType.artist:
        final artist = await getArtistProfileById(id: profile.profileId);
        if (artist == null) {
          return const ErrorNativeProfile();
        }
        return ArtistNativeProfile(data: artist);
      default:
        return const ErrorNativeProfile();
    }
  }

  Future<NativeSong?> getNativeSongById(String id) async {
    return call(() async {
      final song = await _songCollection.doc(id).getOne;
      if (song == null) {
        return null;
      }
      return await _getNativeSong(song: song);
    });
  }

  Future<SentimentReaction> addReaction({
    required SentimentProfileData profile,
    required Sentiment sentiment,
  }) async {
    final reaction = SentimentReaction(
      id: const UuidV8().generate(),
      profile: profile,
      createAt: DateTime.now().millisecondsSinceEpoch,
      updatedAt: DateTime.now().millisecondsSinceEpoch,
    );
    await call(() async {
      final ref = _sentimentCollection.doc(sentiment.id);
      await ref.collection('reactions').doc(reaction.id).add(
            reaction.toJson(),
          );
    });
    return reaction;
  }

  Future<void> removeReaction({
    required SentimentReaction reaction,
    required Sentiment sentiment,
  }) async {
    return await call(() async {
      final ref = _sentimentCollection.doc(sentiment.id);
      await ref.collection('reactions').doc(reaction.id).delete();
    });
  }

  Future<SentimentReaction?> getSentimentReaction({
    required SentimentProfileData profile,
    required Sentiment sentiment,
  }) {
    return call(() async {
      final data = await _sentimentCollection
          .doc(sentiment.id)
          .collection('reactions')
          .where('profile.profileId', isEqualTo: profile.profileId)
          .getPagination(limit: 1);
      if (data.data.isEmpty) return null;
      return SentimentReaction.fromJson(data.data.first);
    });
  }

  Future<void> addSentimentComment({
    required Sentiment sentiment,
    required SentimentComment comment,
  }) async {
    await call(() async {
      final ref = _sentimentCollection.doc(sentiment.id);
      await ref.collection('comments').doc(comment.id).add(
            comment.toJson(),
          );
    });
  }

  Future<void> removeSentimentComment({
    required Sentiment sentiment,
    required SentimentComment comment,
  }) async {
    await call(() async {
      final ref = _sentimentCollection.doc(sentiment.id);
      await ref.collection('comments').doc(comment.id).delete();
    });
  }

  Stream<QuerySnapshot<SentimentComment>> openCommentsStream({
    required Sentiment sentiment,
    SentimentComment? replyComment,
  }) {
    return _sentimentCollection
        .doc(sentiment.id)
        .collection('comments')
        .where(
          'reply_comment',
          isEqualTo: replyComment?.id,
        )
        .orderBy(
          'meta_data.created_at',
          descending: false,
        )
        .withConverter(
          fromFirestore: (snapshot, _) {
            return SentimentComment.fromJson(snapshot.data()!);
          },
          toFirestore: (comment, _) => comment.toJson(),
        )
        .snapshots();
  }

  Future<NativeSentimentComment> getSentimentComment({
    required SentimentComment comment,
  }) async {
    NativeProfile profile = await getNativeProfile(profile: comment.profile);
    return NativeSentimentComment(
      comment: comment,
      profile: profile,
      isOwner: comment.profile.profileId == auth.currentUser?.uid,
    );
  }

  Future<void> addReport({
    required ReportFlag report,
  }) async {
    await call(() => _reportCollection.doc(report.id).set(report));
  }
}
