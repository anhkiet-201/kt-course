part of 'fire_storage_query.dart';

extension FirebaseFireStoragePath on FirebaseFireStorageQuery {
  Reference get userPath =>
      _storage.ref('User').child(auth.currentUser?.uid ?? '');

  Reference get songPath => _storage.ref('Song');

  Reference get userAvatarPath => userPath.child('avatar');

  Reference get userArtistPath => userPath.child('artist');

  Reference get sentimentPath => _storage.ref('Sentiment');
}
