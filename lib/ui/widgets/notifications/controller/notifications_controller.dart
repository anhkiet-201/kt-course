// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:kt_course/core/model/notification/notification.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
import 'package:url_launcher/url_launcher.dart';
part 'notifications_controller.g.dart';

class NotificationsController = _NotificationsControllerBase with _$NotificationsController;

abstract class _NotificationsControllerBase extends BaseController with Store, ApiRepositoryProvider {

  void onTapNotification(Notification notification) {
    apiRepository.markNotificationsAsRead(notification: notification);
    if(notification.url == null) return;
    launchUrl(Uri.parse(notification.url!));
  }

  @override
  FutureOr onDispose() { }
}