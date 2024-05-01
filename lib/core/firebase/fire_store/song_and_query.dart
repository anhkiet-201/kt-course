part of 'fire_store_query.dart';

extension on FirebaseFireStoreQuery {

  Query<TagsMetaData> _tagsUpdatedSince({
    required int day,
  }) {
    var dateAgo =
        DateTime.now().subtract(Duration(days: day)).millisecondsSinceEpoch;
    return _tagsCollection
        .where('lastUpdate', isGreaterThanOrEqualTo: dateAgo)
        .orderBy('lastUpdate', descending: true);
  }

  Query<TagsMetaData> _allTags() {
    return _tagsCollection
        .orderBy('lastUpdate');
  }

  Query<Song> _songUpdatedByTagsSince(TagsMetaData tag,{int dayAgo = 7}) {
    var dateAgo =
        DateTime.now().subtract(Duration(days: dayAgo)).millisecondsSinceEpoch;
    return _songCollection
    .where('tags', arrayContains: tag.name)
    .where('uploadTime', isGreaterThanOrEqualTo: dateAgo,)
        .orderBy('tags')
    .orderBy('uploadTime', descending: true);
  }

}