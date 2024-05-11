import 'dart:async';

import 'package:flutter_animate/flutter_animate.dart';
import 'package:kt_course/ui/widgets/pagination_view/controller/pagination_view_controller.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'social_controller.g.dart';

class SocialController = _SocialControllerBase with _$SocialController;

abstract class _SocialControllerBase extends BaseController with Store {

  late final PaginationViewController paginationController;

  _SocialControllerBase() {
    paginationController = PaginationViewController(paginationDataCallable: FirePaginationData(dataCallable: (_) => Future.delayed(2.seconds)));
  }

  @override
  FutureOr onDispose() {

  }
}