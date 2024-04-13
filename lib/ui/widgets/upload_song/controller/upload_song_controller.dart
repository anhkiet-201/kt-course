import 'dart:async';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/extensions/duration_extensions.dart';
import 'package:kt_course/core/firebase/fire_storage/fire_storage_query.dart';
import 'package:kt_course/core/firebase/fire_storage/upload_item.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/ui/widgets/upload/controller/upload_controller.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/v8.dart';
part 'upload_song_controller.g.dart';

class UploadSongController = _UploadSongControllerBase
    with _$UploadSongController;

abstract class _UploadSongControllerBase extends BaseController
    with Store, FirebaseFireStorageProvider, ApiRepositoryProvider {
  final Song? song;

  _UploadSongControllerBase({this.song}) {
    nameController = TextEditingController();
    _initialize();
    uploadController.onComplete(_onUploadComplete);
    imageUploadController.onComplete(
      (url, token) {
        _imageUrl = '$url&token=$token';
      },
    );
    _listenNameField();
  }

  @action
  _initialize() {
    if (song != null) {
      nameController.text = song!.name;
      descriptionController.text = song?.description ?? '';
      _isPickedAudio = true;
      _url = song!.url;
      if(song?.cover != null) {
        _imageUrl = song?.cover;
        imageUploadController.preview(url: _imageUrl ?? '');
        _isPickedImage = true;
      }
      uploadController.preview(url: _url, fileName: song?.name);
    }
  }

  @readonly
  bool _isLoading = false;

  @readonly
  bool _isPickedAudio = false;

  @readonly
  bool _isPickedImage = false;

  @readonly
  bool _isReady = true;

  @readonly
  String _url = '';

  @readonly
  String? _imageUrl;

  String _token = '';

  final songId = const UuidV8().generate();

  Duration duration = Duration.zero;

  bool _isSuccess = false;

  @computed
  bool get isValid =>
      _url.isNotEmpty &&
      _isValidName &&
      _isReady &&
      (_isPickedImage == (_imageUrl ?? '').isNotEmpty);

  @observable
  bool _isValidName = false;

  late final TextEditingController nameController;

  final descriptionController = TextEditingController();

  final UploadController uploadController = UploadController();
  final UploadController imageUploadController = UploadController();
  final AudioPlayer previewPlayer = AudioPlayer();

  @action
  void _listenNameField() {
    nameController.addListener(() {
      _isValidName = nameController.text.trim().isNotEmpty;
    });
  }

  @action
  Future<void> pickAudio() async {
    if (!await _permissionAudioRequest()) {
      nav.showSnackBar(message: 'Need permision to access photos');
      return;
    }
    final filePickerResult =
        await FilePicker.platform.pickFiles(type: FileType.audio);
    if (filePickerResult == null) {
      _isPickedAudio = false;
      return;
    }
    uploadController.executeUploadTask(
      uploadItem: UploadItem(
        reference: storage.songPath.child(songId),
        file: File(filePickerResult.files.single.path!),
        fileType: UploadFileType.audio,
      ),
    );
    _isPickedAudio = true;
    previewPlayer
        .setSourceDeviceFile(filePickerResult.files.single.path!)
        .then((value) async {
      duration = await previewPlayer.getDuration() ?? Duration.zero;
      _isReady = true;
    });
  }

  @action
  Future<void> pickImage() async {
    if (!await _permissionPhotoRequest()) {
      nav.showSnackBar(message: 'Need permision to access photos');
      return;
    }
    final filePickerResult =
        await FilePicker.platform.pickFiles(type: FileType.image);
    if (filePickerResult == null) {
      _isPickedImage = false;
      return;
    }
    imageUploadController.executeUploadTask(
      uploadItem: UploadItem(
          reference: storage.songPath.child(songId),
          file: File(filePickerResult.files.single.path!),
          fileType: UploadFileType.image,
          fileName: 'cover'),
    );
    _isPickedImage = true;
  }

  @action
  void clearPickedAudio() {
    _isPickedAudio = false;
    _url = '';
    if (song != null) {
      uploadController.clearPreview();
      return;
    }
    if (previewPlayer.state == PlayerState.playing) {
      previewPlayer.stop();
    }
    if (uploadController.isCompleted) {
      uploadController.delete();
    } else {
      uploadController.cancel();
    }
  }

  void previewOrPause() {
    if (previewPlayer.state == PlayerState.playing) {
      previewPlayer.pause();
    } else {
      previewPlayer.play(UrlSource(_url));
    }
  }

  @action
  void clearPickedImage() {
    _isPickedImage = false;
    _imageUrl = '';
    if(song != null) {
      imageUploadController.clearPreview();
      return;
    }
    if (imageUploadController.isCompleted) {
      imageUploadController.delete();
    } else {
      imageUploadController.cancel();
    }
  }

  @action
  Future<void> submit() async {
    if (!isValid || _isLoading) {
      return;
    }
    _isLoading = true;
    try {
      final parseSong = song?.copyWith(
        cover: _imageUrl,
        name: nameController.text.trim(),
        description: descriptionController.text.trim(),
        url: _url,
        token: _token,
      ) ?? Song.create(
        name: nameController.text.trim(),
        duration: duration.inMilliseconds,
        description: descriptionController.text.trim(),
        url: _url,
      ).copyWith(
          id: songId,
          url: _url,
          token: _token,
          cover: _imageUrl);
      await apiRepository.uploadSong(song: parseSong);
      _isSuccess = true;
      nav.pop();
      _isLoading = false;
      nav.showSnackBar(message: 'Uploaded!');
    } catch (error) {
      nav.showSnackBar(error: error);
    }
  }

  Future<bool> _permissionAudioRequest() async {
    await Permission.audio.request();
    return await Permission.photos.isGranted ||
        await Permission.photos.isLimited;
  }

  Future<bool> _permissionPhotoRequest() async {
    await Permission.photos.request();
    return await Permission.photos.isGranted ||
        await Permission.photos.isLimited;
  }

  @action
  void _onUploadComplete(String url, String token) {
    _url = url;
    _token = token;
  }

  @override
  FutureOr onDispose() {
    previewPlayer.dispose();
    if (!_isSuccess) {
      uploadController.delete();
      imageUploadController.delete();
    }
  }
}
