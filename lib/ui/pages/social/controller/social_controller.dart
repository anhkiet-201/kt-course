import 'dart:async';

import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'social_controller.g.dart';

class SocialController = _SocialControllerBase with _$SocialController;

abstract class _SocialControllerBase extends BaseController with Store {

  @override
  FutureOr onDispose() {

  }
}