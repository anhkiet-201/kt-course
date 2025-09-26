// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/model/follow/follow.dart';
import 'package:kt_course/core/model/native_follow/native_follow.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/ui/widgets/pagination_view/controller/pagination_view_controller.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'follow_view_controller.g.dart';

class FollowViewController = _FollowViewControllerBase
    with _$FollowViewController;

abstract class _FollowViewControllerBase extends BaseController
    with Store, ApiRepositoryProvider {
  late final PaginationViewController<NativeFollow, Follow>
      paginationController;

  final FollowViewType type;
  final String id;

  _FollowViewControllerBase({
    required this.id,
    required this.type,
  }) {
    _initialize();
  }

  _initialize() {
    paginationController = PaginationViewController(
      paginationDataCallable: FireNativePaginationData(
        dataCallable: _loadData,
      ),
    );
  }

  Future<FirePaginationNativeParse<NativeFollow, Follow>> _loadData(
      CursorType<Follow>? cursor) {
    return switch (type) {
      FollowViewType.follower => apiRepository.getFollowerById(id: id),
      FollowViewType.following => apiRepository.getFollowingById(id: id)
    };
  }

  @override
  FutureOr onDispose() {}
}

enum FollowViewType {
  following,
  follower;

  String get title =>
      switch (this) { following => 'following', follower => 'follower' };
}
