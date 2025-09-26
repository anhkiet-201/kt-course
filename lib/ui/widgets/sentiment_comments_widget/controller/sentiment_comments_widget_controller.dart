// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/native_sentiment_comment/native_sentiment_comment.dart';
import 'package:kt_course/core/model/sentiment/sentiment.dart';
import 'package:kt_course/core/model/sentiment_comment/sentiment_comment.dart';
import 'package:kt_course/core/model/sentiment_profile_data/sentiment_profile_data.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'sentiment_comments_widget_controller.g.dart';

class SentimentCommentsWidgetController = _SentimentCommentsWidgetControllerBase
    with _$SentimentCommentsWidgetController;

abstract class _SentimentCommentsWidgetControllerBase extends BaseController
    with Store, ApiRepositoryProvider, AuthControllerProvider {
  final contentController = TextEditingController();

  @readonly
  ObservableList<NativeSentimentComment> _comments = ObservableList();

  int get totalComents => _comments.length;

  SentimentComment? replyComment;

  final Sentiment sentiment;

  StreamSubscription? _subscription;

  @readonly
  bool _isInitalized = false;

  @readonly
  bool _hasContent = false;

  _SentimentCommentsWidgetControllerBase({
    this.replyComment,
    required this.sentiment,
  }) {
    _initalize();
  }

  @action
  Future<void> _initalize() async {
    _subscription =
        apiRepository.openCommentsStream(sentiment: sentiment).listen((event) {
      _handleDocsChange(event.docChanges);
      _isInitalized = true;
    });
    contentController.addListener(() {
      _hasContent = contentController.text.trim().isNotEmpty;
    });
  }

  @action
  Future<void> _handleDocsChange(
      List<DocumentChange<SentimentComment>> docChanges) async {
    for (var change in docChanges) {
      final comment = change.doc.data();
      if (comment == null) continue;
      final NativeSentimentComment nativeSentimentComment =
          await apiRepository.getSentimentComment(comment: comment);
      switch (change.type) {
        case DocumentChangeType.added:
          _comments.insert(0, nativeSentimentComment);
          break;
        case DocumentChangeType.modified:
          break;
        case DocumentChangeType.removed:
          _comments.removeWhere((element) => element.id == comment.id);
          break;
      }
    }
  }

  @action
  Future<void> addComment() async {
    try {
      final comment = SentimentComment.create(
        profile: SentimentProfileData(profileId: authController.user!.uuid),
        content: contentController.text,
      );
      await apiRepository.addSentimentComment(
        sentiment: sentiment,
        comment: comment,
      );
      contentController.clear();
    } catch (error) {
      nav.showSnackBar(error: error);
      log.e(error);
    }
  }

  @override
  FutureOr onDispose() {
    _subscription?.cancel();
    contentController.dispose();
  }
}
