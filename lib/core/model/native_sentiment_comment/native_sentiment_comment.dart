import 'package:kt_course/core/model/native_profile/native_profile.dart';
import 'package:kt_course/core/model/sentiment_comment/sentiment_comment.dart';

class NativeSentimentComment<T> {
  final SentimentComment comment;
  final NativeProfile<T> profile;
  final bool isOwner;

  const NativeSentimentComment({
    required this.comment,
    required this.profile,
    required this.isOwner,
  });

  String get id => comment.id;

  String get content => comment.content;

  int get totalReaction => comment.metaData.totalReaction;

  int get totalReply => comment.metaData.totalComment;

  String? get replyCommentId => comment.replyCommentId;

  int get createdAt => comment.metaData.createdAt;

  int get updatedAt => comment.metaData.updatedAt;
}