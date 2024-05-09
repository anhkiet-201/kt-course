// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/core/model/notification/notification.dart';
import 'package:kt_course/core/model/play_list/play_list.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'api_controller.g.dart';

class ApiController = _ApiControllerBase with _$ApiController;

abstract class _ApiControllerBase extends BaseController
    with Store, ApiRepositoryProvider, AuthControllerProvider {
  @readonly
  List<PlayList> _playList = [];

  @readonly
  ObservableList<Notification> _notifications = ObservableList();

  @readonly
  int _totalNewNotifications = 0;

  StreamSubscription? _playlistSubscription;

  StreamSubscription? _notificationsSubscription;

  ReactionDisposer? _disposer;

  _ApiControllerBase() {
    _disposer = reaction((p0) => authController.isLogined, (p0) {
      if (p0) {
        _subscription();
      } else {
        _cancel();
        _playList.clear();
      }
    });
  }

  @action
  void _subscription() {
    _playlistSubscription = apiRepository.openPlaylistSream().listen((event) {
      _playList = event.docs.map((e) => e.data()).toList();
    });
    _notificationsSubscription =
        apiRepository.openNotificationsSream().listen((event) {
      final data = event.docChanges
          .map((e) => e.doc.data())
          .where((element) => element != null)
          .map((e) => e!);
      _totalNewNotifications =
          data.where((element) => !element.isReaded).length;
      _notifications.addAll(data);
    });
  }

  void _cancel() {
    _playlistSubscription?.cancel();
    _notificationsSubscription?.cancel();
  }

  @override
  FutureOr onDispose() {
    _cancel();
    _disposer?.call();
  }
}
