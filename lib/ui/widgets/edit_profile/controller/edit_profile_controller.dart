// ignore_for_file: library_private_types_in_public_api

import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/firebase/fire_storage/fire_storage_query.dart';
import 'package:kt_course/core/firebase/fire_storage/upload_item.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/services/model/gender/gender.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/widgets/upload/controller/upload_controller.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
import 'package:permission_handler/permission_handler.dart';
part 'edit_profile_controller.g.dart';

class EditProfileController = _EditProfileControllerBase
    with _$EditProfileController;

abstract class _EditProfileControllerBase extends BaseController
    with
        Store,
        FirebaseFireStorageProvider,
        FirebaseFireStoreProvider,
        AuthControllerProvider {
  _EditProfileControllerBase() {
    nameController = TextEditingController(
      text: authController.user?.name ?? '',
    );
    uploadController.onComplete(_onUploadComplete);
    _listenNameField();
  }

  @readonly
  bool _isLoading = false;

  @readonly
  bool _isPickedFile = false;

  @readonly
  String _url = '';

  @readonly
  bool _filedHasChange = false;

  @readonly
  late Gender? _changeGender = authController.user?.gender;

  bool _isSuccess = false;

  @computed
  bool get isValid =>
      (_filedHasChange ||
      _isPickedFile ||
      _changeGender != authController.user?.gender) && (
        _isPickedFile == _url.isNotEmpty
      );

  late final TextEditingController nameController;

  final UploadController uploadController = UploadController();

  @action
  void _listenNameField() {
    nameController.addListener(() {
      _filedHasChange = nameController.text.trim().isNotEmpty &&
          nameController.text.trim() != authController.user?.name;
    });
  }

  @action
  Future<void> pickFile() async {
    if (!await _permissionRequest()) {
      nav.showSnackBar(message: 'Need permision to access photos');
      return;
    }
    final filePickerResult =
        await FilePicker.platform.pickFiles(type: FileType.image);
    if (filePickerResult == null) {
      _isPickedFile = false;
      return;
    }
    uploadController.executeUploadTask(
      uploadItem: UploadItem(
        reference: storage.userAvatarPath,
        file: File(filePickerResult.files.single.path!),
        fileType: UploadFileType.image,
        fileName: 'avatar'
      ),
    );
    _isPickedFile = true;
  }

  @action
  void clearPickedImage() {
    _isPickedFile = false;
    _url = '';
    if (uploadController.isCompleted) {
      uploadController.delete();
    } else {
      uploadController.cancel();
    }
  }

  void imageAction() {
    if (_isPickedFile) {
      clearPickedImage();
    } else {
      pickFile();
    }
  }

  @action
  Future<void> submit() async {
    if (!isValid || _isLoading) {
      return;
    }
    _isLoading = true;
    try {
      final user = authController.user;
      if (user == null) {
        return;
      }
      await fireStore.addUser(
        user.copyWith(
          name: nameController.text.trim(),
          avatar: _url.isNotEmpty ? _url : user.avatar,
          gender: _changeGender
        ),
      );
      _isSuccess = true;
    } catch (error) {
      nav.showSnackBar(error: error);
    }
    nav.pop();
    _isLoading = false;
    nav.showSnackBar(message: 'Updated!');
  }

  Future<bool> _permissionRequest() async {
    await Permission.photos.request();
    return await Permission.photos.isGranted ||
        await Permission.photos.isLimited;
  }

  @action
  void _onUploadComplete(String url, String token) => _url = '$url&token=$token';

  @action
  void selectGender(Gender gender) {
    if (gender == _changeGender) {
      return;
    }
    _changeGender = gender;
  }

  @override
  FutureOr onDispose() {
    if (!_isSuccess) {
      uploadController.delete();
    }
  }
}
