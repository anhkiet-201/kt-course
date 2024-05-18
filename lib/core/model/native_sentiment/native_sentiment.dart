import 'package:kt_course/core/model/native_profile/native_profile.dart';
import 'package:kt_course/core/model/sentiment/sentiment.dart';
import 'package:kt_course/core/model/sentiment_media/sentiment_media.dart';
import 'package:kt_course/core/model/sentiment_meta_data/sentiment_meta_data.dart';
import 'package:kt_course/core/model/sentiment_reaction/sentiment_reaction.dart';

class NativeSentiment<T> {

  final Sentiment _sentiment;
  final NativeProfile<T> _profile;
  final SentimentReaction? reaction;

  const NativeSentiment({
    required Sentiment sentiment,
    required NativeProfile<T> profile,
    required this.reaction,
  }): _sentiment = sentiment, _profile = profile;

  String? get content => _sentiment.content;

  Sentiment get rawSentiment => _sentiment;

  String get id => _sentiment.id;

  bool get isPublic => _sentiment.isPublic;

  SentimentMetaData get metaData => _sentiment.metaData;

  NativeProfile<T> get profile => _profile;

  List<SentimentMedia>? get sentimentMedia => _sentiment.sentimentMedia;
}

