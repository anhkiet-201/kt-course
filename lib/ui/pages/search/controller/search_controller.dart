// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/core/data/local/local_storage_key_predefined.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/artist/artist.dart';
import 'package:kt_course/core/model/native_song/native_song.dart';
import 'package:kt_course/core/model/tags_meta_data/tags_meta_data.dart';
import 'package:kt_course/core/model/user/user.dart';
import 'package:kt_course/core/reactive/storage_value/controller/storage_value.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
import 'package:rxdart/rxdart.dart';
part 'search_controller.g.dart';

class SearchController = _SearchControllerBase with _$SearchController;

abstract class _SearchControllerBase extends BaseController
    with Store, ApiRepositoryProvider {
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

  final StorageValue<List<String>> recentlySearchedkeywords = StorageValue(
      key: LocalStorageKeyPredefined.recentlySearchedkeywords, initValue: []);

  Map<String, CursorType>? nativeSearchCursor;

  @readonly
  ObservableList<TagsMetaData> _tags = ObservableList();

  @readonly
  bool _isLoadingTags = false;

  _SearchControllerBase() {
    _initalize();
  }

  @action
  _initalize() async {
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
    reaction((_) => !_isFocusing && _shouldShowResult, (p0) {
      if (p0) {
        final keywords = recentlySearchedkeywords.value.reversed.toSet();
        keywords.remove(searchController.text.trim());
        keywords.add(searchController.text.trim());
        if (keywords.length >= 20) {
          keywords.remove(keywords.last);
        }
        recentlySearchedkeywords.updateValue(keywords.toList().reversed.toList());
        log.i('Saved keywords');
      }
    });
    _isLoadingTags = true;
    final data = await apiRepository.getListHotTags(day: 7);
    _tags.addAll(data.data);
    _isLoadingTags = false;
  }

  void onTapKeyword(String keyword) => searchController.text = keyword;

  void onRemoveKeyword(String keyword) {
    final keywords = recentlySearchedkeywords.value.toSet();
    keywords.remove(keyword);
    recentlySearchedkeywords.updateValue(keywords.toList());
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
    final response = await apiRepository.search(keyword: keyword);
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
