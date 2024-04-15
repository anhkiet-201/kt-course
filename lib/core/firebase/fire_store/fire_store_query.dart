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
import 'package:kt_course/core/services/model/artist/artist.dart';
import 'package:kt_course/core/services/model/native_song/native_song.dart';
import 'package:kt_course/core/services/model/pay_intent/pay_intent.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/core/services/model/user/user.dart';
import 'package:kt_course/core/services/model/user_subscription/user_subscription.dart';

part 'fire_store_path.dart';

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
    await call(() => _userCollection.doc(user.uuid).add(user.toJson()));
  }

  Future<User?> getUserByUID(String uid) async {
    final data = await call(() => _userCollection.doc(uid).getOne);
    if (data == null) return null;
    return User.fromJson(data);
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> onUserChange(String uuid) =>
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

  Future<Artist?> getArtistProfileById({required String id}) async {
    return call(() async {
      final data = await _artistCollection.doc(id).getOne;
      if (data == null) return null;
      return Artist.fromJson(data);
    });
  }

  Future<void> uploadSong({required Song song}) async {
    await call(() => _songCollection.doc(song.id).set(song.toJson()));
  }

  Future<void> deleteSong({required Song song}) async {
    await call(() async {
      await storage.deleteByUrl(url: song.url);
      await _songCollection.doc(song.id).delete();
    });
  }

  Future<FirePagination<Song>> getAllUploadedSongsByUser(
      {CursorType? cursor, int limit = 20, required User user}) async {
    return await _songCollection
        .where('artistId', isEqualTo: user.artistId)
        .getPagination(
          cursor: cursor,
          limit: limit,
          converter: (element) {
            return Song.fromJson(element);
          },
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

  Future<FirePagination<NativeSong>> getSongByCondition({
    required SongCondition condition,
    CursorType? cursor,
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
      converter: (element) {
        return Song.fromJson(element);
      },
    );
    final nativeSongs = <NativeSong>[];
    for (var element in songData.data) {
      final nvSong = await _getNativeSong(song: element);
      if (nvSong != null) {
        nativeSongs.add(nvSong);
      }
    }
    return FirePagination(cursor: songData.cursor, data: nativeSongs);
  }

  Future<List<SubscriptionPlans>> getSubscriptionPlans() async {
    return _plansCollection.getList((data) => SubscriptionPlans.fromJson(data));
  }

  Future<void> addSubscription({
    required UserSubscription subscription,
    required User user,
  }) async {
   await addUser(user.copyWith(subscription: subscription));
  }

  Future<void> removeSubscription({
    required User user,
  }) async {
    await addUser(user.copyWith(subscription: null));
  }

  Future<PayIntent> getPayIntentBySecrect({
    required String secret,
  }) async {
    try {
      final response = await get(
        Uri.parse('_paymentIntents/$secret'),
        headers: _headers,
      );
      throwIf((response.statusCode) >= 400,
          APIError(messages: ['Some error from payment!']));
      return PayIntent.fromJson(json.decode(response.body));
    } catch (e) {
      throw APIError(messages: ['Some error from payment!']);
    }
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
          'amount': plans.price,
          'currency': plans.currency,
          'customer': user.stripeId,
          'receipt_email': user.email,
          'description': plans.id,
        },
      );
      throwIf((response.statusCode) >= 400,
          APIError(messages: ['Some error from payment!']));
      return PayIntent.fromJson(json.decode(response.body));
    } catch (e) {
      throw APIError(messages: ['Some error from payment!']);
    }
  }

  // Future<PayIntent> getPayIntentInfo({
  //   required String
  // }) async {

  // }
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
