import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kt_course/core/firebase/extensions/fire_store_extensions.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/services/model/artist/artist.dart';
import 'package:kt_course/core/services/model/native_search/native_search.dart';
import 'package:kt_course/core/services/model/native_song/native_song.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/core/services/model/user/user.dart';

part 'fire_store_path.dart';

class FirebaseFireStoreQuery
    with FirebaseFireStorageProvider, FirebaseAuthProvider {
  FirebaseFirestore get _fireStore => FirebaseFirestore.instance;

  /// Use for add new or update user data
  Future<void> addUser(User user) async {
    await call(() => _userCollection.doc(user.uuid).set(user, SetOptions()));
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
          transaction.set(_artistCollection.doc(art.id), art.toJson());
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

  Future<FirePagination<Song>> getAllUploadedSongsByUser(
      {CursorType<Song>? cursor, int limit = 20, required User user}) async {
    return await _songCollection
        .where('artistId', isEqualTo: user.artistId)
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

  Future<FirePaginationNativeParse<NativeSong, Song>> getSongByCondition({
    required SongCondition condition,
    CursorType<Song>? cursor,
  }) async {
    const limit = 20;
    final query = switch (condition) {
      SongCondition.latest =>
        _songCollection.orderBy('uploadTime', descending: true),
      SongCondition.mostLike =>
        _songCollection.orderBy('uploadTime', descending: true),
      SongCondition.mostViews =>
        _songCollection.orderBy('listenCount', descending: true),
      _ => _songCollection
    };
    final songData = await query.getPagination(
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
      paginationSong = await searchSong(keyword: keyword, limit: limit);
      paginationArtist = await searchArtist(keyword: keyword, limit: limit);
      paginationUser = await searchUser(keyword: keyword, limit: limit);
    } else {
      for (var cursor in nativeSearchCursor.entries) {
        switch (cursor.key) {
          case 'Song':
            paginationSong = await searchSong(
                keyword: keyword,
                limit: limit,
                cursor: cursor.value as QueryDocumentSnapshot<Song>?);
            break;
          case 'Artist':
            paginationArtist = await searchArtist(
                keyword: keyword,
                limit: limit,
                cursor: cursor.value as QueryDocumentSnapshot<Artist>?);
            break;
          case 'User':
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
}

enum SongCondition {
  latest,
  mostViews,
  mostLike;

  String get label => switch (this) {
        latest => 'Latest',
        mostViews => 'Most Views',
        mostLike => 'Most Like'
      };
}
