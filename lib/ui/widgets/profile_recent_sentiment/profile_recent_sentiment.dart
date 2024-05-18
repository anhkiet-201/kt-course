import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/core/model/sentiment_profile_data/sentiment_profile_data.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';
import 'package:kt_course/ui/widgets/profile_recent_sentiment/controller/profile_recent_sentiment_controller.dart';
import 'package:kt_course/ui/widgets/sentiment/sentiment.dart';

class ProfileRecentSentiment extends StatelessWidget with AuthControllerProvider {
  const ProfileRecentSentiment({super.key, required this.profile,});
  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final ctrl = ProfileRecentSentimentController(profile: profile);
    return Observer(
      builder: (context) {
        return Column(
          children: [
            for(int i = 0; i < ctrl.sentiments.length; i++)
            SentimentWidget(
              profile: SentimentProfileData(profileId: authController.user!.uuid),
              nativeSentiment: ctrl.sentiments.elementAt(i),
            )
          ],
        );
      }
    );
  }
}