// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/services/model/artist/artist.dart';
import 'package:kt_course/core/services/model/native_song/native_song.dart';
import 'package:kt_course/core/services/model/user/user.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
import 'package:rxdart/rxdart.dart';
part 'search_controller.g.dart';

class SearchController = _SearchControllerBase with _$SearchController;

abstract class _SearchControllerBase extends BaseController
    with Store, FirebaseFireStoreProvider {
  late final TextEditingController searchController;
  late final ScrollController scrollController;
  late final StreamController<String> _searchStream;
  late final FocusNode focusNode;

  @readonly
  bool _shouldShowOptions = false;

  @readonly
  bool _shouldShowResult = false;

  @readonly
  bool _isLoading = false;

  @readonly
  bool _isFocusing = false;

  @readonly
  ObserverList<SearchListItem> _data = ObserverList();

  Map<String, CursorType>? nativeSearchCursor;

  _SearchControllerBase() {
    focusNode = FocusNode();
    scrollController = ScrollController();
    searchController = TextEditingController();
    searchController.addListener(_onSearchInput);
    _searchStream = StreamController();
    _searchHandle();
    scrollController.addListener(() {
      focusNode.unfocus();
    });
    focusNode.addListener(() {
      _isFocusing = focusNode.hasFocus;
    });
  }

  @action
  _onSearchInput() {
    _shouldShowOptions = searchController.text.isNotEmpty;
    _searchStream.sink.add(searchController.text);
  }

  _searchHandle() {
    _searchStream.stream
        .debounceTime(const Duration(milliseconds: 500))
        .distinct()
        .listen((event) async {
      if (event.isEmpty) {
        _shouldShowResult = false;
        return;
      }
      _isLoading = true;
      await _fetchData(event);
      _shouldShowResult = true;
      _isLoading = false;
    });
  }

  _fetchData(String keyword) async {
    final response = await fireStore.search(keyword: keyword);
    _data.clear();
    nativeSearchCursor = response.nativeSearchCursor;
    final parsedList = <SearchListItem>[];
    parsedList
      ..addAll(
        response.nativeSongs.map(
          (e) => SearchSongListItem(e.song.name, e),
        ),
      )
      ..addAll(
        response.artists.map(
          (e) => SearchArtistListItem(e.name, e),
        ),
      )
      ..addAll(
        response.users.map(
          (e) => SearchUserListItem(e.name, e),
        ),
      );
    parsedList.sort(((a, b) => a.name.compareTo(b.name)));
    for (var element in parsedList) {
      _data.add(element);
    }
  }

  @action
  backToRecommended() {
    _shouldShowResult = false;
    focusNode.unfocus();
  }

  @action
  clearSearchInput() {
    searchController.clear();
  }

  showFilter() {}

  @override
  FutureOr onDispose() {
    searchController.dispose();
    scrollController.dispose();
    _searchStream.close();
    focusNode.dispose();
  }
}

abstract interface class SearchListItem<T> {
  final String name;
  final T item;
  const SearchListItem(this.name, this.item);
}

class SearchSongListItem extends SearchListItem<NativeSong> {
  SearchSongListItem(super.name, super.item);
}

class SearchArtistListItem extends SearchListItem<Artist> {
  SearchArtistListItem(super.name, super.item);
}

class SearchUserListItem extends SearchListItem<User> {
  SearchUserListItem(super.name, super.item);
}
