// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/firebase/fire_store/fire_store_query.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/services/model/native_song/native_song.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'discover_recommended_section_controller.g.dart';

class DiscoverRecommendedSectionController = _DiscoverRecommendedSectionControllerBase
    with _$DiscoverRecommendedSectionController;

abstract class _DiscoverRecommendedSectionControllerBase extends BaseController
    with Store, FirebaseFireStoreProvider {
  @readonly
  bool _isLoading = true;

  @readonly
  ObservableList<NativeSong> _data = ObservableList();

  FirePaginationNativeParse<NativeSong, Song>? _pagination;

  _DiscoverRecommendedSectionControllerBase(SongCondition condition) {
    _initialize(condition);
  }

  @action
  Future<void> _initialize(SongCondition condition) async {
    try {
      _pagination = await fireStore.getSongByCondition(condition: condition);
      _data.addAll(_pagination?.data ?? []);
      _isLoading = false;
    } catch(_) {
      nav.showSnackBar(message: 'Error while loading');
    }
  }

  Future<void> seeDetails(int index) async {
    final data = List<NativeSong>.from(_pagination?.data ?? []);
    if(data.isEmpty) return;
    final temp = data.first;
    data[0] = data[index];
    data[index] = temp;
    nav.toPlaylistDetails(
      pagination: FirePaginationNativeParse(
        cursor: _pagination?.cursor,
        data: data,
      ),
    );
  }

  @override
  FutureOr onDispose() {}
}
