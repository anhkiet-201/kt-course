import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/gen/assets.gen.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/comment_item/comment_item.dart';
import 'package:kt_course/ui/widgets/custom_textfield/custom_textfield.dart';
import 'package:kt_course/ui/widgets/sentiment_comments_widget/controller/sentiment_comments_widget_controller.dart';
import 'package:lottie/lottie.dart';

class SentimentCommentsWidget extends StatelessWidget
    with ControllerProvider<SentimentCommentsWidgetController> {
  const SentimentCommentsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Scaffold(
      body: Observer(builder: (context) {
        return ctrl.comments.isEmpty
            ? _empty
            : CustomScrollView(
                slivers: [
                  Observer(builder: (context) {
                    return SliverList.builder(
                      itemCount: ctrl.comments.length,
                      itemBuilder: (BuildContext context, int index) {
                        return CommentItem(
                          comment: ctrl.comments.elementAt(index),
                          sentiment: ctrl.sentiment,
                        );
                      },
                    );
                  })
                ],
              );
      }),
      bottomNavigationBar: _bottomNavigationBar,
    );
  }

  Widget get _bottomNavigationBar => Builder(builder: (context) {
        final ctrl = controller(context);
        return Container(
          padding: const EdgeInsets.all(16),
          color: context.color.background,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: CustomTextField(
                  controller: ctrl.contentController,
                  radius: 25,
                  hintText: 'your_comment'.tr(context: context),
                ),
              ),
              const SizedBox(
                width: 16,
              ),
              Observer(builder: (context) {
                return Visibility(
                  visible: ctrl.hasContent,
                  child: SButton(
                    expand: false,
                    style: SButtonStyle.wrapItem,
                    onPressed: ctrl.addComment,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: context.color.primary,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Text('Post'),
                      ),
                    ),
                  ),
                );
              })
            ],
          ),
        );
      });

  Widget get _empty => SafeArea(
        child: Builder(builder: (context) {
          return Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Lottie.asset(
                    Assets.lotties.emptySearch,
                  ),
                  Text(
                    'no_comments'.tr(),
                    style: context.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.color.onBackground.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      );
}

class _CommentItem extends StatelessWidget {
  const _CommentItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // _avatar,
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // _name,
                    // _content,
                  ],
                ),
              )
            ],
          ),
        ),
        // _images,
        // _sentimentPlayer,
        // _reactionBar,
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(),
        )
      ],
    );
  }
}
