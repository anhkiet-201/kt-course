// ignore_for_file: library_private_types_in_public_api
import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/core/model/song/song.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/demo_player/demo_player_controller_provider.dart';
import 'package:kt_course/ui/widgets/pagination_view/controller/pagination_view_controller.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
import 'package:rxdart/rxdart.dart';
part 'song_picker_controller.g.dart';

class SongPickerController = _SongPickerControllerBase
    with _$SongPickerController;

abstract class _SongPickerControllerBase extends BaseController
    with Store, ApiRepositoryProvider, DemoPlayerControllerProvider {
  late final PaginationViewController<NativeSong, Song>
      paginationViewController;

  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final StreamController<String> _searchStream = StreamController();
  final FocusNode focusNode = FocusNode();

  String? _keyword;
  NativeSong? pickedSong;

  _SongPickerControllerBase() {
    _initialize();
  }

  _initialize() {
    paginationViewController = PaginationViewController(
        enablePullDown: false,
        paginationDataCallable: FireNativePaginationData(
          dataCallable: (cursor) {
            return apiRepository.getSongForPicker(
              cursor: cursor,
              keyword: _keyword,
            );
          },
        ),
        scrollController: scrollController);
    _searchHandle();
    searchController.addListener(() {
      _searchStream.sink.add(searchController.text.trim());
    });
    scrollController.addListener(() {
      focusNode.unfocus();
    });
  }

  _searchHandle() {
    _searchStream.stream
        .skip(1)
        .debounceTime(const Duration(milliseconds: 500))
        .distinct()
        .listen((event) async {
      _keyword = event.trim();
      paginationViewController.onRefresh();
      demoPlayerController.stop();
    });
  }

  void select(NativeSong song) {
    pickedSong = song;
    nav.pop();
  }

  @override
  FutureOr onDispose() {
    searchController.dispose();
    scrollController.dispose();
    _searchStream.close();
    focusNode.dispose();
    demoPlayerController.stop();
  }
}
