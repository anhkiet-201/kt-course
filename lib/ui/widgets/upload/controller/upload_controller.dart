// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:kt_course/core/firebase/fire_storage/upload_item.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'upload_controller.g.dart';

class UploadController = _UploadControllerBase with _$UploadController;

abstract class _UploadControllerBase extends BaseController
    with Store, FirebaseFireStorageProvider {

  @action
  void preview({
    required String url,
    String? fileName,
  }) {
    _process = 1.0;
    _isCompleted = true;
    _url = url;
    if(fileName != null) {
      _fileName = fileName;
    }
  }

  @action
  void clearPreview() {
    _process = 0;
    _isCompleted = false;
    _url = '';
    _fileName = '...';
  }

  @readonly
  double _process = 0;

  @readonly
  bool _isCompleted = false;

  @readonly 
  bool _isUploading = false;

  @readonly
  String _url = '';

  UploadTask? _task;

  Function(String url, String token)? _completeCallBack;

  @readonly
  String _fileName = '...';

  @action
  Future<void> executeUploadTask({required UploadItem uploadItem}) async {
    log.i('Upload file ${uploadItem.fileName}${uploadItem.fileExtension}');
    _fileName = '${uploadItem.fileName}.${uploadItem.fileExtension}';
    _isUploading = true;
    _task = storage.upload(uploadItem: uploadItem, reference: uploadItem.reference);
    _task?.snapshotEvents.listen((event) {
      if (event.totalBytes == 0) return;
      _process = (event.bytesTransferred / event.totalBytes);
    }).onDone(() async {
      final parseUrl = (await _task?.snapshot.ref.getDownloadURL() ?? '').split('&token=');
      _url = '${parseUrl.first}&token=${parseUrl.last}';
      _isUploading = false;
      if(_completeCallBack != null) {
        _completeCallBack!(parseUrl.first, parseUrl.last);
      }
      _isCompleted = true;
      log.i('Upload file complete');
    });
  }

  void onComplete(Function(String url, String token) completeCallBack) {
    _completeCallBack = completeCallBack;
  }

  Future<bool> pause() async => await _task?.pause() ?? false;

  @action
  Future<bool> cancel() async {
    final result = await _task?.cancel() ?? false;
    if(result) {
      _isCompleted = false;
    }
    return result;
  }

  Future<bool> resume() async => await _task?.resume() ?? false;

  @action
  Future<void> delete() async {
    await _task?.snapshot.ref.delete();
    _isCompleted = false;
  }

  @override
  FutureOr onDispose() {}
}