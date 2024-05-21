// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/native_sentiment_comment/native_sentiment_comment.dart';
import 'package:kt_course/core/model/sentiment/sentiment.dart';
import 'package:kt_course/core/model/sentiment_comment/sentiment_comment.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'comment_item_controller.g.dart';

class CommentItemController = _CommentItemControllerBase
    with _$CommentItemController;

abstract class _CommentItemControllerBase extends BaseController
    with Store, ApiRepositoryProvider, AuthControllerProvider {
  final SentimentComment comment;
  final Sentiment sentiment;
  _CommentItemControllerBase({
    required this.comment,
    required this.sentiment,
  }) {
    _initalize();
  }

  @readonly
  bool _isLoading = false;

  @computed
  bool get _hasError => _nativeSentimentComment == null;

  @readonly
  NativeSentimentComment? _nativeSentimentComment;

  bool get isOwner {
    return comment.profile.profileId == authController.user?.uuid;
  }

  @action
  Future<void> _initalize() async {
    try {
      _isLoading = true;
      _nativeSentimentComment =
          await apiRepository.getSentimentComment(comment: comment);
      _isLoading = false;
    } catch (error) {
      log.e(error);
    }
  }

  Future<void> removeComment(SentimentComment comment) async {
    try {
      await apiRepository.removeSentimentComment(
        sentiment: sentiment,
        comment: comment,
      );
    } catch (error) {
      nav.showSnackBar(error: error);
      log.e(error);
    }
  }

  void openReply() {
    nav.toSentimentComments(
      sentiment: sentiment,
      replyComment: comment,
    );
  }

  @override
  FutureOr onDispose() {}
}
