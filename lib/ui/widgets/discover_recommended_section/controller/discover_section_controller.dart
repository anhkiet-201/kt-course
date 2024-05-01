// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/model/playable/playable_list.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'discover_section_controller.g.dart';

typedef DiscoverSectionExecutable = Future<List<PlayableList>> Function();
class DiscoverSectionController = _DiscoverSectionControllerBase
    with _$DiscoverSectionController;

abstract class _DiscoverSectionControllerBase extends BaseController
    with Store, FirebaseFireStoreProvider {
  @readonly
  bool _isLoading = true;

  @readonly
  ObservableList<PlayableList> _data = ObservableList();

  final DiscoverSectionType _discoverSectionType;

  _DiscoverSectionControllerBase(this._discoverSectionType) {
    _initialize();
  }

  @action
  Future<void> _initialize() async {
    try {
      final data = await _discoverSectionType.executable();
      _data.addAll(data);
      _isLoading = false;
    } catch(_) {
      nav.showSnackBar(message: 'Error while loading');
    }
  }

  Future<void> seeDetails(int index) async {
    nav.toPlaylistDetails(
      playableList: _data.elementAt(index),
      typeIndex: _discoverSectionType.index,
    );
  }

  @override
  FutureOr onDispose() {}
}

enum DiscoverSectionType with FirebaseFireStoreProvider {
  hotWithin7Days;

  String get title => switch(this) {
    hotWithin7Days => 'Playlists based on %/hot tags% within a %/Week%.',
  };

  DiscoverSectionExecutable get executable => switch(this) {
    hotWithin7Days => fireStore.getHotTagsSong
  };
}