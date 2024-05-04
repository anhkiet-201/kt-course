// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'pagination_view_controller.g.dart';

class PaginationViewController<T> = _PaginationViewControllerBase<T>
    with _$PaginationViewController;

abstract class _PaginationViewControllerBase<T> extends BaseController
    with Store {
  final Future<FirePagination<T>> Function(CursorType<T>? cursor) dataCallable;
  late final ScrollController scrollController;
  final bool enablePullDown;
  final bool enablePullUp;

  @readonly
  CursorType<T>? _cursor;

  @readonly
  ObservableList<T> _data = ObservableList();

  @readonly
  bool _isLoading = false;

  @readonly
  bool _isLoadingMore = false;

  @computed
  bool get shouldShowLoadmore => _cursor != null || _isLoadingMore;

  _PaginationViewControllerBase({
    required Future<FirePagination<T>> Function(
      CursorType<T>? cursor,
    ) callableFunc,
    this.enablePullDown = true,
    this.enablePullUp = true,
  }) : dataCallable = callableFunc {
    _initialize();
  }

  @action
  Future<void> _initialize() async {
    scrollController = ScrollController();
    _isLoading = true;
    final rdata = await _onLoadData();
    _data.addAll(rdata);
    _isLoading = false;
  }

  @action
  Future<void> _scrollListen() async {}

  Future<List<T>> _onLoadData({CursorType<T>? cursor}) async {
    try {
      final response = await dataCallable(cursor);
      _cursor = response.cursor;
      return response.data;
    } catch (error) {
      log.e(error);
      rethrow;
    }
  }

  @action
  onRefresh() async {
    log.i('Refreshing');
    try {
      _cursor = null;
      _isLoadingMore = false;
      final rdata = await _onLoadData(cursor: _cursor);
      _data.clear();
      _data.addAll(rdata);
    } catch (error) {
      log.e(error);
      nav.showSnackBar(message: 'refreshing_error');
    }
    log.i('Refresh complete!');
  }

  @action
  onLoadMore() async {
    if (shouldShowLoadmore || _isLoading) {
      return;
    }
    log.i('Loading more!');
    _isLoadingMore = true;
    try {
      final rdata = await _onLoadData(cursor: _cursor);
      _data.addAll(rdata);
    } catch (error) {
      log.e(error);
      nav.showSnackBar(message: 'load_more_error'.tr());
    }
    _isLoadingMore = false;
    log.i('Load more complete!');
  }

  @action
  T removeElementByIndex(int index) => _data.removeAt(index);

  @action
  bool removeElement(T element) => _data.remove(element);

  @action
  void addElement(T element) => _data.add(element);

  @action
  void addAllElements(Iterable<T> iterable) => _data.addAll(iterable);

  @override
  FutureOr onDispose() {}
}
