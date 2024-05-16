import 'package:kt_course/core/model/native_profile/native_profile.dart';
import 'package:kt_course/core/model/sentiment/sentiment.dart';
import 'package:kt_course/core/model/sentiment_media/sentiment_media.dart';
import 'package:kt_course/core/model/sentiment_meta_data/sentiment_meta_data.dart';

class NativeSentiment<T> {

  final Sentiment _sentiment;
  final NativeProfile<T> _profile;

  const NativeSentiment({
    required Sentiment sentiment,
    required NativeProfile<T> profile,
  }): _sentiment = sentiment, _profile = profile;

  String? get content => _sentiment.content;

  String get id => _sentiment.id;

  bool get isPublic => _sentiment.isPublic;

  SentimentMetaData get metaData => _sentiment.metaData;

  NativeProfile<T> get profile => _profile;

  List<SentimentMedia>? get sentimentMedia => _sentiment.sentimentMedia;
}

