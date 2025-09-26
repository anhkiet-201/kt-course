import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:jiffy/jiffy.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/gen/assets.gen.dart';
import 'package:kt_course/global/api/api_controller_provider.dart';
import 'package:kt_course/core/model/notification/notification.dart' as model;
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';
import 'package:kt_course/ui/widgets/notifications/controller/notifications_controller.dart';
import 'package:lottie/lottie.dart';

class SNotifications extends StatelessWidget
    with ApiControllerProvider, ControllerProvider<NotificationsController> {
  const SNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Observer(builder: (context) {
      if (apiController.notifications.isEmpty) {
        return _empty;
      }
      return ListView.builder(
        itemCount: apiController.notifications.length,
        itemBuilder: (_, index) {
          final notification = apiController.notifications.elementAt(index);
          return _buildNotificationItem(notification);
        },
      );
    });
  }

  Widget get _empty => Builder(builder: (context) {
        return SizedBox(
          height: context.height * 0.7,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(Assets.lotties.emptySearch),
                Text(
                  'no_notifications'.tr(),
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.color.onBackground.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
        );
      });

  Widget _buildNotificationItem(model.Notification notification) {
    return Builder(builder: (context) {
      return SButton(
        style: SButtonStyle.wrapItem,
        onPressed: () => controller(context).onTapNotification(notification),
        child: Container(
          height: 68,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          margin: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 2,
          ),
          decoration: BoxDecoration(
            color: context.color.onBackground.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              SImage(
                borderRadius: BorderRadius.circular(50),
                url: notification.image,
                errorView: _errorImage,
                width: 52,
                height: 52,
              ),
              const SizedBox(
                width: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    notification.title,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    notification.title,
                    style: context.textTheme.labelSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    Jiffy.parseFromMillisecondsSinceEpoch(notification.time)
                        .fromNow(),
                    style: context.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.color.onBackground.withOpacity(0.5),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
              const Spacer(),
              if (!notification.isReaded)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const SizedBox.square(
                    dimension: 10,
                  ),
                )
            ],
          ),
        ),
      );
    });
  }

  Widget get _errorImage => Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: Colors.black12,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Icon(
          Icons.notifications,
          color: Colors.white.withOpacity(0.5),
        ),
      );
}
