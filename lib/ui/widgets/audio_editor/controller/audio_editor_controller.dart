// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/core/model/song/song.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';

part 'audio_editor_controller.g.dart';

class AudioEditorController = _AudioEditorControllerBase
    with _$AudioEditorController;

abstract class _AudioEditorControllerBase extends BaseController with Store {
  @readonly
  bool _isLoading = false;

  final AudioPlayer _audioPlayer = AudioPlayer();

  @readonly
  late RangeValues _rangeValues;

  int get duration => song?.duration ?? 0;

  @readonly
  Duration _position = Duration.zero;

  NativeSong? nativeSong;

  Song? get song => nativeSong?.song;

  @observable
  bool _isAudioLoading = false;

  @computed
  bool get isAudioLoading {
    return _isAudioLoading && !_isPlaying;
  }

  @readonly
  bool _isPlaying = false;

  ReactionDisposer? _disposer;

  AudioEditResult? get result {
    if (nativeSong == null) {
      return null;
    }
    return AudioEditResult(
      nativeSong: nativeSong!,
      start: (duration * (_rangeValues.start / 100)).toInt(),
      end: (duration * (_rangeValues.end / 100)).toInt(),
    );
  }

  _AudioEditorControllerBase({
    required AudioEditSource source,
    required double start,
    required double end,
  }) {
    _rangeValues = RangeValues(start, end);
    _initialize(source);
  }

  @action
  Future<void> _initialize(AudioEditSource source) async {
    switch (source) {
      case AudioFromSong s:
        nativeSong = s.nativeSong;
        break;
      default:
        break;
    }

    ///
    _audioPlayer.onPlayerStateChanged.listen((event) {
      _isPlaying = (event == PlayerState.playing);
    });
    _audioPlayer.onPositionChanged.listen((event) {
      _position = event;
    });
    _disposer = reaction((_) => _position, (p0) {
      if (p0.inMilliseconds >= duration * (_rangeValues.end / 100)) {
        stop();
      }
    });
  }

  @action
  Future<void> play() async {
    if (song == null) {
      return;
    }
    _isLoading = true;
    await _audioPlayer.play(
      UrlSource('${song!.url}&token=${song!.token}'),
      position: Duration(
        milliseconds: (duration * (_rangeValues.start / 100)).toInt(),
      ),
    );
    _isLoading = false;
  }

  @action
  Future<void> stop() async {
    _isLoading = false;
    await _audioPlayer.stop();
  }

  void pop() {}

  @action
  void onChanged(RangeValues rangeValues) {
    _rangeValues = rangeValues;
  }

  @override
  FutureOr onDispose() {
    _audioPlayer.dispose();
    _disposer?.call();
  }
}

class AudioEditResult {
  final NativeSong nativeSong;
  final int start;
  final int end;
  const AudioEditResult({
    required this.nativeSong,
    required this.start,
    required this.end,
  });
}

abstract interface class AudioEditSource {
  final String path;
  const AudioEditSource(this.path);
}

class AudioFromSong extends AudioEditSource {
  final NativeSong nativeSong;
  AudioFromSong({required this.nativeSong})
      : super('${nativeSong.song.url}&token=${nativeSong.song.token}');
}

class AudioFromFile extends AudioEditSource {
  AudioFromFile({required String path}) : super(path);
}
