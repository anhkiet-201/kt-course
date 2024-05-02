// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/core/model/play_list/play_list.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'api_controller.g.dart';

class ApiController = _ApiControllerBase with _$ApiController;

abstract class _ApiControllerBase extends BaseController with Store, ApiRepositoryProvider, AuthControllerProvider {

  @readonly
  List<PlayList> _playList = [];

  StreamSubscription? _subscription;

  ReactionDisposer? _disposer;

  _ApiControllerBase() {
    _disposer = reaction((p0) => authController.isLogined, (p0) {
      if(p0) {
        _subscription = apiRepository.openPlaylistSream().listen((event) {
          _playList = event.docs.map((e) => e.data()).toList();
        });
      } else {
        _subscription?.cancel();
        _playList.clear();
      }
    });
  }

  @override
  FutureOr onDispose() {
    _disposer?.call();
  }
}