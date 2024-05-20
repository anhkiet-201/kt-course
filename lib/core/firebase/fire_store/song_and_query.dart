part of 'fire_store_query.dart';

extension on FirebaseFireStoreQuery {
  Query<TagsMetaData> _tagsUpdatedSince({
    required int day,
  }) {
    var dateAgo =
        DateTime.now().subtract(Duration(days: day)).millisecondsSinceEpoch;
    return _tagsCollection
        .where('lastUpdate', isGreaterThanOrEqualTo: dateAgo)
        .where('numberOfUses', isGreaterThan: 0)
        .orderBy('numberOfUses', descending: true)
        .orderBy('lastUpdate', descending: true);
  }

  Query<SongMetaData> _songsMetaDataAddedMostSince({
    required int day,
  }) {
    var dateAgo =
        DateTime.now().subtract(Duration(days: day)).millisecondsSinceEpoch;
    return _songsMetaDataCollection
        .where('lastUpdate', isGreaterThanOrEqualTo: dateAgo)
        .orderBy('lastUpdate', descending: true)
        .orderBy('numberAddPlaylist', descending: true);
  }

  Query<TagsMetaData> _allTags() {
    return _tagsCollection.orderBy('lastUpdate');
  }

  Query<Song> _songUpdatedByTagsSince(TagsMetaData tag, {int dayAgo = 7}) {
    var dateAgo =
        DateTime.now().subtract(Duration(days: dayAgo)).millisecondsSinceEpoch;
    return _songCollection
        .where('tags', arrayContains: tag.name)
        .where(
          'uploadTime',
          isGreaterThanOrEqualTo: dateAgo,
        )
        .orderBy('tags')
        .orderBy('uploadTime', descending: true);
  }

  Future<Song?> _songFromMetaDat(SongMetaData metaData) async {
    return (await call(() => _songCollection.doc(metaData.songId).getOne));
  }

  Future<FirePagination<Song>> _getRecommendedSongs({
    required Song song,
    int? limit,
    CursorType<Song>? cursor,
  }) async {
    return call(() => _songCollection
        .where('id', isNotEqualTo: song.id)
        .where('tags', arrayContainsAny: (song.tags?.isEmpty ?? true) ? null : song.tags)
        .orderBy('id')
        .orderBy('tags')
        .orderBy('listenCount', descending: true)
        .getPagination(limit: limit, cursor: cursor));
  }
}
