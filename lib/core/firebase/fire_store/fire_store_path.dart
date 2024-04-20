part of 'fire_store_query.dart';

extension on FirebaseFireStoreQuery {
  CollectionReference<User> get _userCollection =>
      _fireStore.collection('User').withConverter<User>(
            fromFirestore: (snapshot, _) => User.fromJson(snapshot.data()!),
            toFirestore: (user, _) => user.toJson(),
          );

  CollectionReference<Artist> get _artistCollection =>
      _fireStore.collection('Artist').withConverter<Artist>(
            fromFirestore: (snapshot, _) => Artist.fromJson(snapshot.data()!),
            toFirestore: (artist, _) => artist.toJson(),
          );

  CollectionReference<Song> get _songCollection =>
      _fireStore.collection('Song').withConverter<Song>(
            fromFirestore: (snapshot, _) => Song.fromJson(snapshot.data()!),
            toFirestore: (song, _) => song.toJson(),
          );
}
