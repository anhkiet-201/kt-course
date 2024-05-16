import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/ui/pages/social/controller/social_controller.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/pagination_view/pagination_view.dart';
import 'package:kt_course/ui/widgets/sentiment/sentiment.dart';
import 'package:visibility_detector/visibility_detector.dart';

class SocialPage extends StatelessWidget
    with ControllerProvider<SocialController> {
  const SocialPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('title_social'.tr(context: context, args: [
          'app_name'.tr(context: context),
        ])),
      ),
      body: VisibilityDetector(
        key: const Key('social-view'),
        onVisibilityChanged: (info) {
          ctrl.init();
        },
        child: PaginationView(
          controller: ctrl.paginationController,
          listItemBuilder: (_, __, data) {
            return Sentiment(
              nativeSentiment: data,
            );
          },
        ),
      ),
      floatingActionButton: SButton(
        style: SButtonStyle.filled,
        expand: false,
        onPressed: nav.toCreateSentiment,
        child: Icon(
          Icons.edit_rounded,
          color: context.color.onBackground,
        ),
      ),
    );
  }
}
