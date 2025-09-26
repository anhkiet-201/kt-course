// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/follow/follow.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';

part 'follow_button_controller.g.dart';

class FollowButtonController = _FollowButtonControllerBase with _$FollowButtonController;

abstract class _FollowButtonControllerBase extends BaseController with Store, ApiRepositoryProvider {

  @readonly
  bool _isInittalizing = false;

  @readonly
  bool _isLoading = false;

  @computed
  bool get isFollowed => _follow != null;

  @observable
  Follow? _follow;

  final String _id;
  final String _type;

  _FollowButtonControllerBase(this._id, this._type) {
    _initalize();
  }

  @action
  _initalize() async {
    _isInittalizing = true;
    _follow = await apiRepository.checkFollowed(id: _id);
    _isInittalizing = false;
  }

  @action
  Future<void> followOrUnFollow() async {
    try {
      _isLoading = true;
      if(isFollowed) {
        await apiRepository.unFollowById(follow: _follow!);
      } else {
        await apiRepository.followById(type: _type, id: _id);
      }
      _follow = await apiRepository.checkFollowed(id: _id);
    } catch(error) {
      log.e(error);
      nav.showSnackBar(error: error);
    }
    _isLoading = false;
  }

  @override
  FutureOr onDispose() { }
}