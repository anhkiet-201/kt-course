// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';

part 'discover_controller.g.dart';

class DiscoverController = _DiscoverControllerBase with _$DiscoverController;

abstract class _DiscoverControllerBase extends BaseController with Store {
  @readonly
  TopbarOption _selectedOption = TopbarOption.all;

  @action
  void selectOption(TopbarOption option) {}

  void showAccountSheet() {
    nav.toAccount();
  }

  @override
  FutureOr onDispose() {}
}

enum TopbarOption {
  all,
  category;

  String get title => switch (this) { all => 'Tất cả', category => 'Thể loại' };
}
