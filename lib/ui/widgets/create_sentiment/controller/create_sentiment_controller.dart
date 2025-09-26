// ignore_for_file: library_private_types_in_public_api
import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/firebase/fire_storage/fire_storage_query.dart';
import 'package:kt_course/core/firebase/fire_storage/upload_item.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/core/model/sentiment/sentiment.dart';
import 'package:kt_course/core/model/sentiment_media/sentiment_media.dart';
import 'package:kt_course/core/model/sentiment_profile_data/sentiment_profile_data.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/demo_player/demo_player_controller_provider.dart';
import 'package:kt_course/ui/widgets/audio_editor/controller/audio_editor_controller.dart';
import 'package:kt_course/ui/widgets/upload/controller/upload_controller.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
import 'package:permission_handler/permission_handler.dart';
part 'create_sentiment_controller.g.dart';

class CreateSentimentController = _CreateSentimentControllerBase
    with _$CreateSentimentController;

abstract class _CreateSentimentControllerBase extends BaseController
    with
        Store,
        FirebaseFireStorageProvider,
        ApiRepositoryProvider,
        AuthControllerProvider,
        DemoPlayerControllerProvider {
  @readonly
  ObservableList<UploadController> _uploadImages = ObservableList();

  @readonly
  late Sentiment _sentiment;

  @readonly
  ObservableList<String> _images = ObservableList();

  final contentController = TextEditingController();

  @observable
  bool hasContent = false;

  @readonly
  bool _isLoading = false;

  bool _isComplete = false;

  @readonly
  AudioEditResult? _audioEditResult;

  double get startProgress {
    if (_audioEditResult == null) return 0;
    return (_audioEditResult!.start /
            _audioEditResult!.nativeSong.song.duration) *
        100;
  }

  double get endProgress {
    if (_audioEditResult == null) return 100;
    return (_audioEditResult!.end /
            _audioEditResult!.nativeSong.song.duration) *
        100;
  }

  _CreateSentimentControllerBase() {
    _initialize();
  }

  @computed
  bool get cancelable {
    return !(_uploadImages.isNotEmpty &&
            _uploadImages.length == _images.length ||
        _audioEditResult != null ||
        hasContent);
  }

  @action
  _initialize() {
    _sentiment = Sentiment.create(
      profile: SentimentProfileData(
        profileId: authController.user!.uuid,
      ),
    );
    contentController.addListener(() {
      hasContent = contentController.text.trim().isNotEmpty;
    });
  }

  @action
  Future<void> pickImages() async {
    if (!await _permissionPhotoRequest()) {
      nav.showSnackBar(message: 'need_photo_permission');
      return;
    }
    final filePickerResult = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: true,
    );
    if (filePickerResult == null) {
      return;
    }
    _clearUploadImages();
    for (var file in filePickerResult.files) {
      final uploadController = UploadController();
      uploadController.onComplete((url, token) {
        _images.add('$url&token=$token');
      });
      uploadController.executeUploadTask(
        uploadItem: UploadItem(
          reference: storage.sentimentPath.child(_sentiment.id),
          file: File(file.path!),
          fileType: UploadFileType.audio,
        ),
      );
      _uploadImages.add(uploadController);
    }
  }

  Future<bool> _permissionPhotoRequest() async {
    await Permission.photos.request();
    return await Permission.photos.isGranted ||
        await Permission.photos.isLimited;
  }

  void _clearUploadImages() {
    for (var element in _uploadImages) {
      if (element.isCompleted) {
        element.delete();
      } else {
        element.cancel();
      }
    }
    _uploadImages.clear();
  }

  @action
  void removeImage(UploadController uploadController) {
    if (uploadController.isCompleted) {
      uploadController.delete();
    } else {
      uploadController.cancel();
    }
    _uploadImages.remove(uploadController);
  }

  Future<void> selectSong() async {
    final song = await nav.toSongPicker();
    if (song != null) {
      await openEditor(nativeSong: song);
    }
  }

  @action
  void removeSong() {
    demoPlayerController.stop();
    _audioEditResult = null;
  }

  @action
  Future<void> openEditor({
    required NativeSong nativeSong,
    double start = 0,
    double end = 100,
  }) async {
    demoPlayerController.stop();
    _audioEditResult = await nav.toAudioEditor(
      source: AudioFromSong(nativeSong: nativeSong),
      start: start,
      end: end,
    );
  }

  @action
  Future<void> post() async {
    if (_isLoading) return;
    _isLoading = true;
    try {
      await apiRepository.createSentiment(
        sentiment: _sentiment.copyWith(
          content: contentController.text.trim(),
          sentimentMedia: <SentimentMedia>[
            SentimentImagesMedia(images: _images),
            if (_audioEditResult != null)
              SentimentSongMedia(songs: [
                SongMediaItem(
                  songId: _audioEditResult!.nativeSong.song.id,
                  start: _audioEditResult!.start,
                  end: _audioEditResult!.end,
                ),
              ])
          ],
        ),
      );
      _isComplete = true;
      nav.showSnackBar(message: 'sentiment_posted_successfully');
      nav.pop();
    } catch (error) {
      nav.showSnackBar(error: error);
      log.e(error);
    }
    _isLoading = false;
  }

  @override
  FutureOr onDispose() {
    if (!_isComplete) {
      _clearUploadImages();
    }
    demoPlayerController.stop();
    contentController.dispose();
  }
}
