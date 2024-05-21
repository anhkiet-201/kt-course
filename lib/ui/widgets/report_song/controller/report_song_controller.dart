// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/report_flag/report_flag.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
import 'package:uuid/v8.dart';
part 'report_song_controller.g.dart';

class ReportSongController = _ReportSongControllerBase
    with _$ReportSongController;

abstract class _ReportSongControllerBase extends BaseController
    with Store, ApiRepositoryProvider, AuthControllerProvider {
  final String songId;

  final TextEditingController reasonController = TextEditingController();

  @readonly
  bool _isReady = false;

  @readonly
  bool _isLoading = false;

  _ReportSongControllerBase({required this.songId}) {
    _initalize();
  }

  @action
  _initalize() {
    reasonController.addListener(() {
      _isReady = reasonController.text.trim().isNotEmpty;
    });
  }

  @action
  Future<void> add() async {
    try {
      _isLoading = true;
      await apiRepository.addReport(
          report: ReportFlag(
        id: const UuidV8().generate(),
        uid: authController.user!.uuid,
        songId: songId,
        reason: reasonController.text,
      ));
      _isLoading = false;
      nav.showSnackBar(message: 'reported_a_song');
      nav.pop();
    } catch (error) {
      nav.showSnackBar(error: error);
      log.e(error);
    }
  }

  @override
  FutureOr onDispose() {
    reasonController.dispose();
  }
}
