// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'confirm_delete_song_controller.g.dart';

class ConfirmDeleteSongController = _ConfirmDeleteSongControllerBase
    with _$ConfirmDeleteSongController;

abstract class _ConfirmDeleteSongControllerBase extends BaseController
    with Store, FirebaseFireStoreProvider {
  final Song song;

  final confirmInput = TextEditingController();

  @readonly
  bool _isLoading = false;

  _ConfirmDeleteSongControllerBase({required this.song});

  @action
  Future<void> confim() async {
    if (confirmInput.text.trim() != 'Confirm') {
      nav.showSnackBar(message: 'Please enter \'Confirm\' to delete!');
      return;
    }
    _isLoading = true;
    bool result = false;
    try {
      await fireStore.deleteSong(song: song);
      result = true;
    } catch (error) {
      nav.showSnackBar(error: error);
      result = false;
    }
    nav.pop(result: result);
    _isLoading = false;
  }

  @override
  FutureOr onDispose() {}
}
