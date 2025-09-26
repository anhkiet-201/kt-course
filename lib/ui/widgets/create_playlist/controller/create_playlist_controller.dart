// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/play_list/play_list.dart';
import 'package:kt_course/global/api/api_controller_provider.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'create_playlist_controller.g.dart';

class CreatePlaylistController = _CreatePlaylistControllerBase
    with _$CreatePlaylistController;

abstract class _CreatePlaylistControllerBase extends BaseController
    with Store, ApiRepositoryProvider, ApiControllerProvider {
  @readonly
  bool _isLoading = false;

  @readonly
  bool _isvalid = false;

  final TextEditingController editingController = TextEditingController();

  _CreatePlaylistControllerBase() {
    _initialize();
  }

  @action
  _initialize() {
    editingController.addListener(() {
      _isvalid = editingController.text.trim().length >= 3 &&
          !apiController.playList
              .any((element) => element.name == editingController.text.trim());
    });
  }

  @action
  Future<void> createPlaylist() async {
    _isLoading = true;
    try {
      await apiRepository.createPlaylist(PlayList.create(
        name: editingController.text.trim(),
      ));
      nav.pop();
    } catch (error) {
      log.e(error);
      nav.showSnackBar(error: error);
    }
    _isLoading = false;
  }

  @override
  FutureOr onDispose() {
    editingController.dispose();
  }
}
