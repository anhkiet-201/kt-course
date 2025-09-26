// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/native_sentiment/native_sentiment.dart';
import 'package:kt_course/core/model/sentiment_profile_data/sentiment_profile_data.dart';
import 'package:kt_course/core/model/sentiment_reaction/sentiment_reaction.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'sentiment_controller.g.dart';

class SentimentController = _SentimentControllerBase with _$SentimentController;

abstract class _SentimentControllerBase extends BaseController
    with Store, ApiRepositoryProvider {
  final NativeSentiment nativeSentiment;
  final SentimentProfileData profile;

  _SentimentControllerBase({
    required this.nativeSentiment,
    required this.profile,
  }) {
    reaction = nativeSentiment.reaction;
  }

  @observable
  SentimentReaction? reaction;

  @computed
  bool get isReacted => reaction != null;

  @readonly
  late int _reactionCount = nativeSentiment.metaData.totalReaction;

  @readonly
  late int _commentCount = nativeSentiment.metaData.totalComment;

  @action
  Future<void> addReaction() async {
    try {
      reaction = await apiRepository.addReaction(
        profile: profile,
        sentiment: nativeSentiment.rawSentiment,
      );
      _reactionCount++;
    } catch (error) {
      nav.showSnackBar(error: error);
      log.e(error);
    }
  }

  @action
  Future<void> openComment() async {
    _commentCount = await nav.toSentimentComments(
      sentiment: nativeSentiment.rawSentiment,
    );
  }

  @action
  Future<void> removeReaction() async {
    if (reaction == null) return;
    try {
      await apiRepository.removeReaction(
        reaction: reaction!,
        sentiment: nativeSentiment.rawSentiment,
      );
      _reactionCount--;
      reaction = null;
    } catch (error) {
      nav.showSnackBar(error: error);
      log.e(error);
    }
  }

  @override
  FutureOr onDispose() {}
}
