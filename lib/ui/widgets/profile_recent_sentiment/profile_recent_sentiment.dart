import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/model/sentiment_profile_data/sentiment_profile_data.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';
import 'package:kt_course/ui/widgets/profile_recent_sentiment/controller/profile_recent_sentiment_controller.dart';
import 'package:kt_course/ui/widgets/sentiment/sentiment.dart';

class ProfileRecentSentiment extends StatelessWidget
    with AuthControllerProvider {
  const ProfileRecentSentiment({
    super.key,
    required this.profile,
  });
  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final ctrl = ProfileRecentSentimentController(profile: profile);
    return Observer(builder: (context) {
      return Visibility(
        visible: ctrl.sentiments.isNotEmpty,
        child: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 16,
                ),
                child: Text(
                  'recent_sentiments'.tr(),
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              for (int i = 0; i < ctrl.sentiments.length; i++)
                SentimentWidget(
                  profile: SentimentProfileData(
                      profileId: authController.user!.uuid),
                  nativeSentiment: ctrl.sentiments.elementAt(i),
                )
            ],
          ),
        ),
      );
    });
  }
}
