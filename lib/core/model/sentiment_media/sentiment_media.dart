// ignore_for_file: depend_on_referenced_packages

enum SentimentMediaType {
  images,
  audios,
  song,
  playlist;

  static SentimentMediaType fromJson(Map<String, dynamic> json) {
    return SentimentMediaType.values
        .firstWhere((element) => element.name == (json['type'] as String));
  }
}

abstract interface class MediaItem {
  late final int uploadedAt;
  late final int updatedAt;
  MediaItem({
    int? uploadedAt,
    int? updatedAt,
  }) {
    this.updatedAt = updatedAt ?? DateTime.now().millisecondsSinceEpoch;
    this.uploadedAt = uploadedAt ?? DateTime.now().millisecondsSinceEpoch;
  }
  Map<String, dynamic> toJson();
}

class SourceMediaItem extends MediaItem {
  final String url;
  SourceMediaItem({
    required this.url,
     super.uploadedAt,
     super.updatedAt,
  });

  factory SourceMediaItem.fromJson(Map<String, dynamic> json) =>
      SourceMediaItem(
        url: json['url'],
        uploadedAt: json['uploaded_at'],
        updatedAt: json['updated_at'],
      );

  @override
  Map<String, dynamic> toJson() => {
        'url': url,
        'uploaded_at': uploadedAt,
        'updated_at': updatedAt,
      };
}

class SongMediaItem extends MediaItem {
  final String songId;
  final int start;
  final int end;

  SongMediaItem({
    required this.songId,
    required this.start,
    required this.end,
     super.updatedAt,
     super.uploadedAt,
  });

  factory SongMediaItem.fromJson(Map<String, dynamic> json) => SongMediaItem(
        songId: json['songId'],
        uploadedAt: json['uploaded_at'],
        updatedAt: json['updated_at'],
        start: (json['start'] as num).toInt(),
        end: (json['end'] as num).toInt(),
      );

  @override
  Map<String, dynamic> toJson() => {
        'songId': songId,
        'uploaded_at': uploadedAt,
        'updated_at': updatedAt,
        'start': start,
        'end': end,
      };
}

class PlaylistMediaItem extends MediaItem {
  final String playlistId;
  PlaylistMediaItem({
    required this.playlistId,
    required super.updatedAt,
    required super.uploadedAt,
  });

  factory PlaylistMediaItem.fromJson(Map<String, dynamic> json) =>
      PlaylistMediaItem(
        playlistId: json['playlist_id'],
        uploadedAt: json['uploaded_at'],
        updatedAt: json['updated_at'],
      );

  @override
  Map<String, dynamic> toJson() => {
        'playlist_id': playlistId,
        'uploaded_at': uploadedAt,
        'updated_at': updatedAt,
      };
}

class SentimentMedia {
  final SentimentMediaType type;
  final List<MediaItem> media;
  const SentimentMedia({required this.type, required this.media});

  factory SentimentMedia.fromJson(Map<String, dynamic> json) {
    final sentimentType = SentimentMediaType.fromJson(json);
    final mediaItems = json['media'] as List<dynamic>;
    return SentimentMedia(
        type: sentimentType,
        media: switch (sentimentType) {
          SentimentMediaType.images ||
          SentimentMediaType.audios =>
            mediaItems.map((e) => SourceMediaItem.fromJson(e)).toList(),
          SentimentMediaType.playlist =>
            mediaItems.map((e) => PlaylistMediaItem.fromJson(e)).toList(),
          SentimentMediaType.song =>
            mediaItems.map((e) => SongMediaItem.fromJson(e)).toList()
        });
  }

  Map<String, dynamic> toJson() {
    return {'type': type.name, 'media': media.map((e) => e.toJson())};
  }
}

class SentimentImagesMedia extends SentimentMedia {
  SentimentImagesMedia({
    required List<String> images,
  }) : super(
          type: SentimentMediaType.images,
          media: images.map((e) => SourceMediaItem(url: e)).toList(),
        );
}

class SentimentAudiosMedia extends SentimentMedia {
  SentimentAudiosMedia({
    required List<String> audios,
  }) : super(
          type: SentimentMediaType.audios,
          media: audios.map((e) => SourceMediaItem(url: e)).toList(),
        );
}

class SentimentSongMedia extends SentimentMedia {
  const SentimentSongMedia({
    required List<SongMediaItem> songs,
  }) : super(
          type: SentimentMediaType.song,
          media: songs,
        );
}

class SentimentPlaylistsMedia extends SentimentMedia {
  const SentimentPlaylistsMedia({
    required List<PlaylistMediaItem> playlist,
  }) : super(
          type: SentimentMediaType.playlist,
          media: playlist,
        );
}
