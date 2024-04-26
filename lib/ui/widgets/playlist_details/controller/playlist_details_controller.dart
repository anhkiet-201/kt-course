// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/common/extensions/duration_extensions.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/services/model/native_song/native_song.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/global/player/base/player_source.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'playlist_details_controller.g.dart';

class PlaylistDetailsController = _PlaylistDetailsControllerBase
    with _$PlaylistDetailsController;

abstract class _PlaylistDetailsControllerBase extends BaseController
    with Store, PlayerControllerProvider {
  final FirePaginationNativeParse<NativeSong, Song> _pagination;

  NativeSong get firstSong => _pagination.data.first;

  List<NativeSong> get data => _pagination.data;

  String get totalDuration {
    final total = data.map((e) => e.song.duration).reduce((value, element) => value + element);
    return Duration(milliseconds: total).toHms;
  }

  @readonly
  late Playlist _playlist;

  _PlaylistDetailsControllerBase({required FirePaginationNativeParse<NativeSong, Song> pagination})
      : _pagination = pagination, _playlist = Playlist(
        source: pagination.data,
      );

  play() {
    playerController.playWithSource(
      playerSource: _playlist
    );
  }

  @override
  FutureOr onDispose() {}
}
