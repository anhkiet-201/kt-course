// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/native_sentiment/native_sentiment.dart';
import 'package:kt_course/core/model/sentiment_profile_data/sentiment_profile_data.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'profile_recent_sentiment_controller.g.dart';

class ProfileRecentSentimentController = _ProfileRecentSentimentControllerBase
    with _$ProfileRecentSentimentController;

abstract class _ProfileRecentSentimentControllerBase extends BaseController
    with Store, ApiRepositoryProvider, AuthControllerProvider {
  final Profile profile;

  @readonly
  ObservableList<NativeSentiment> _sentiments = ObservableList();

  _ProfileRecentSentimentControllerBase({
    required this.profile,
  }) {
    _initialize();
  }

  @action
  Future<void> _initialize() async {
    try {
      final data = await apiRepository.getSentimentsByProfile(
        profileData: SentimentProfileData(profileId: authController.user!.uuid),
        profile: profile,
      );
      _sentiments.addAll(data.data);
    } catch (error) {
      nav.showSnackBar(error: error);
      log.e(error);
    }
  }

  @override
  FutureOr onDispose() {}
}
