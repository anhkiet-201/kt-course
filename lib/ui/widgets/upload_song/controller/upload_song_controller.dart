// ignore_for_file: library_private_types_in_public_api

import 'dart:async';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/widgets.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/firebase/fire_storage/fire_storage_query.dart';
import 'package:kt_course/core/firebase/fire_storage/upload_item.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/ui/widgets/tags_input/controller/tags_input_controller.dart';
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
  late final TagsInputController tagsInputController;
  final Song? previousSong;

  _UploadSongControllerBase({this.previousSong})
      : song = previousSong ??
            Song.create(
              name: '',
              duration: 0,
              url: '',
            ) {
    tagsInputController = TagsInputController(initTags: song.tags ?? []);
    nameController = TextEditingController();
    _initialize();
    _listenTextField();
  }

  @observable
  Song song;

  @action
  _initialize() {
    uploadController.onComplete(_onUploadComplete);
    imageUploadController.onComplete(
      (url, token) {
        song = song.copyWith(cover: '$url&token=$token');
      },
    );
    if (previousSong != null) {
      nameController.text = song.name;
      descriptionController.text = song.description ?? '';
      _isPickedAudio = true;
      if (song.cover != null) {
        imageUploadController.preview(url: song.cover ?? '');
        _isPickedImage = true;
      }
      uploadController.preview(url: song.url, fileName: song.name);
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

  final songId = const UuidV8().generate();

  Duration duration = Duration.zero;

  bool _isSuccess = false;

  @computed
  bool get isValid => song.name.isNotEmpty && song.url.isNotEmpty && hasChange;

  @computed
  bool get hasChange {
    if (previousSong == null) return true;
    return song.name != previousSong?.name ||
        song.token != previousSong?.token ||
        song.description != previousSong?.description ||
        song.cover != previousSong?.cover ||
        tagsInputController.tags.length != (song.tags ?? []).length ||
        tagsInputController.tags
            .where((element) => !(song.tags ?? []).contains(element))
            .isNotEmpty;
  }

  late final TextEditingController nameController;

  final descriptionController = TextEditingController();

  final UploadController uploadController = UploadController();
  final UploadController imageUploadController = UploadController();
  final AudioPlayer previewPlayer = AudioPlayer();

  @action
  void _listenTextField() {
    nameController.addListener(() {
      song = song.copyWith(name: nameController.text);
    });
    descriptionController.addListener(() {
      song = song.copyWith(description: descriptionController.text);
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
      final duration = await previewPlayer.getDuration() ?? Duration.zero;
      song = song.copyWith(duration: duration.inMilliseconds);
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
    song = song.copyWith(url: '');
    if (previousSong != null) {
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
      previewPlayer.play(UrlSource(song.url));
    }
  }

  @action
  void clearPickedImage() {
    _isPickedImage = false;
    song = song.copyWith(cover: null);
    if (previousSong != null) {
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
      final parseSong = song.copyWith(
        tags: tagsInputController.values,
        id: songId,
      );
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
    song = song.copyWith(url: url, token: token);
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
