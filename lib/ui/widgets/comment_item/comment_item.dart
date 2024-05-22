import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/native_profile/native_profile.dart';
import 'package:kt_course/core/model/native_sentiment_comment/native_sentiment_comment.dart';
import 'package:kt_course/core/model/sentiment/sentiment.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/widgets/avatar/avatar.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/makeup_text/makeup_text.dart';

class CommentItem extends StatelessWidget
    with ApiRepositoryProvider, AuthControllerProvider {
  const CommentItem({
    super.key,
    required this.comment,
    required this.sentiment,
  });
  final NativeSentimentComment comment;
  final Sentiment sentiment;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _avatar,
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _name,
                    _content,
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget get _avatar => Builder(builder: (context) {
        final avatar = switch (comment.profile) {
          UserNativeProfile user => Avatar.user(user: user.data),
          ArtistNativeProfile artist => Avatar.artist(artist: artist.data),
          _ => null
        };
        return SizedBox.square(
          dimension: 50,
          child: avatar,
        );
      });

  Widget get _name => Builder(builder: (context) {
        final name = switch (comment.profile) {
          UserNativeProfile user => user.data.name,
          ArtistNativeProfile artist => artist.data.name,
          _ => ''
        };
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Text(
                name,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              Text(
                Jiffy.parseFromMillisecondsSinceEpoch(comment.createdAt)
                    .fromNow(),
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.color.onBackground.withOpacity(0.5),
                ),
              ),
              const Spacer(),
              if (comment.comment.profile.profileId ==
                  authController.user?.uuid)
                SButton(
                  style: SButtonStyle.wrapItem,
                  expand: false,
                  onPressed: () {
                    nav.showConfirm(
                      _confirmSheet,
                    );
                  },
                  child: Icon(
                    Icons.more_vert,
                    color: context.color.onBackground,
                  ),
                )
            ],
          ),
        );
      });

  Widget get _confirmSheet => Builder(builder: (context) {
        return SafeArea(
          child: Container(
            decoration: BoxDecoration(
                color: Color.lerp(
                    context.color.background, SColors.cardContainer, 0.5),
                borderRadius: BorderRadius.circular(10)),
            margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
            child: TextButton(
              onPressed: removeComment,
              style: TextButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Icon(
                        Icons.delete_forever_rounded,
                        color: Colors.redAccent,
                      ),
                    ),
                    Text(
                      'delete'.tr(),
                      style: context.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        );
      });

  Widget get _content => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 16,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: context.color.onBackground.withOpacity(0.2),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: MakeupText(text: comment.content),
            ),
          ),
        );
      });

  Future<void> removeComment() async {
    try {
      nav.pop();
      await apiRepository.removeSentimentComment(
        sentiment: sentiment,
        comment: comment.comment,
      );
    } catch (error) {
      nav.showSnackBar(error: error);
      log.e(error);
    }
  }
}
