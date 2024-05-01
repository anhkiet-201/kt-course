import 'dart:async';

import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'library_controller.g.dart';

class LibraryController = _LibraryControllerBase with _$LibraryController;

abstract class _LibraryControllerBase extends BaseController with Store {

  @override
  FutureOr onDispose() {

  }
}