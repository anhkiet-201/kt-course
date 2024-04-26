// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'premium_controller.g.dart';

class PremiumController = _PremiumControllerBase with _$PremiumController;

abstract class _PremiumControllerBase extends BaseController with Store {

  @override
  FutureOr onDispose() {

  }
}