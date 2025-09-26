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

  CollectionReference<SubscriptionPlans> get _plansCollection =>
      _fireStore.collection('SubscriptionPlans').withConverter<SubscriptionPlans>(
            fromFirestore: (snapshot, _) => SubscriptionPlans.fromJson(snapshot.data()!),
            toFirestore: (plan, _) => plan.toJson(),
          );

  CollectionReference<Song> get _songCollection =>
      _fireStore.collection('Song').withConverter<Song>(
            fromFirestore: (snapshot, _) => Song.fromJson(snapshot.data()!),
            toFirestore: (song, _) => song.toJson(),
          );

  CollectionReference<TagsMetaData> get _tagsCollection =>
      _fireStore.collection('TagsMetaData').withConverter<TagsMetaData>(
            fromFirestore: (snapshot, _) =>
                TagsMetaData.fromJson(snapshot.data()!),
            toFirestore: (tag, _) => tag.toJson(),
          );
  
  CollectionReference<SongMetaData> get _songsMetaDataCollection =>
      _fireStore.collection('SongsMetaData').withConverter<SongMetaData>(
            fromFirestore: (snapshot, _) =>
                SongMetaData.fromJson(snapshot.data()!),
            toFirestore: (songMetaData, _) => songMetaData.toJson(),
          );

  CollectionReference<PlayList> get _playlistCollection =>
      _fireStore.collection('Playlist').withConverter<PlayList>(
            fromFirestore: (snapshot, _) => PlayList.fromJson(snapshot.data()!),
            toFirestore: (playlist, _) => playlist.toJson(),
          );

  CollectionReference<Follow> get _followCollection =>
      _fireStore.collection('Follow').withConverter<Follow>(
            fromFirestore: (snapshot, _) => Follow.fromJson(snapshot.data()!),
            toFirestore: (follow, _) => follow.toJson(),
          );

  CollectionReference<Sentiment> get _sentimentCollection =>
      _fireStore.collection('Sentiment').withConverter<Sentiment>(
            fromFirestore: (snapshot, _) => Sentiment.fromJson(snapshot.data()!),
            toFirestore: (sentiment, _) => sentiment.toJson(),
          );

  CollectionReference<ReportFlag> get _reportCollection =>
      _fireStore.collection('ReportFlags').withConverter<ReportFlag>(
            fromFirestore: (snapshot, _) =>
                ReportFlag.fromJson(snapshot.data()!),
            toFirestore: (report, _) => report.toJson(),
          );
}
