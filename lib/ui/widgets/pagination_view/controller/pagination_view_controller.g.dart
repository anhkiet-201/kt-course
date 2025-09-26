// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagination_view_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PaginationViewController<T, C>
    on _PaginationViewControllerBase<T, C>, Store {
  Computed<bool>? _$shouldShowLoadmoreComputed;

  @override
  bool get shouldShowLoadmore => (_$shouldShowLoadmoreComputed ??=
          Computed<bool>(() => super.shouldShowLoadmore,
              name: '_PaginationViewControllerBase.shouldShowLoadmore'))
      .value;

  late final _$_cursorAtom =
      Atom(name: '_PaginationViewControllerBase._cursor', context: context);

  QueryDocumentSnapshot<C>? get cursor {
    _$_cursorAtom.reportRead();
    return super._cursor;
  }

  @override
  QueryDocumentSnapshot<C>? get _cursor => cursor;

  @override
  set _cursor(QueryDocumentSnapshot<C>? value) {
    _$_cursorAtom.reportWrite(value, super._cursor, () {
      super._cursor = value;
    });
  }

  late final _$_dataAtom =
      Atom(name: '_PaginationViewControllerBase._data', context: context);

  ObservableList<T> get data {
    _$_dataAtom.reportRead();
    return super._data;
  }

  @override
  ObservableList<T> get _data => data;

  @override
  set _data(ObservableList<T> value) {
    _$_dataAtom.reportWrite(value, super._data, () {
      super._data = value;
    });
  }

  late final _$_isLoadingAtom =
      Atom(name: '_PaginationViewControllerBase._isLoading', context: context);

  bool get isLoading {
    _$_isLoadingAtom.reportRead();
    return super._isLoading;
  }

  @override
  bool get _isLoading => isLoading;

  @override
  set _isLoading(bool value) {
    _$_isLoadingAtom.reportWrite(value, super._isLoading, () {
      super._isLoading = value;
    });
  }

  late final _$_isLoadingMoreAtom = Atom(
      name: '_PaginationViewControllerBase._isLoadingMore', context: context);

  bool get isLoadingMore {
    _$_isLoadingMoreAtom.reportRead();
    return super._isLoadingMore;
  }

  @override
  bool get _isLoadingMore => isLoadingMore;

  @override
  set _isLoadingMore(bool value) {
    _$_isLoadingMoreAtom.reportWrite(value, super._isLoadingMore, () {
      super._isLoadingMore = value;
    });
  }

  late final _$_initializeAsyncAction = AsyncAction(
      '_PaginationViewControllerBase._initialize',
      context: context);

  @override
  Future<void> _initialize() {
    return _$_initializeAsyncAction.run(() => super._initialize());
  }

  late final _$_scrollListenAsyncAction = AsyncAction(
      '_PaginationViewControllerBase._scrollListen',
      context: context);

  @override
  Future<void> _scrollListen() {
    return _$_scrollListenAsyncAction.run(() => super._scrollListen());
  }

  late final _$onRefreshAsyncAction =
      AsyncAction('_PaginationViewControllerBase.onRefresh', context: context);

  @override
  Future onRefresh() {
    return _$onRefreshAsyncAction.run(() => super.onRefresh());
  }

  late final _$onLoadMoreAsyncAction =
      AsyncAction('_PaginationViewControllerBase.onLoadMore', context: context);

  @override
  Future onLoadMore() {
    return _$onLoadMoreAsyncAction.run(() => super.onLoadMore());
  }

  late final _$_PaginationViewControllerBaseActionController =
      ActionController(name: '_PaginationViewControllerBase', context: context);

  @override
  void lazyInit() {
    final _$actionInfo = _$_PaginationViewControllerBaseActionController
        .startAction(name: '_PaginationViewControllerBase.lazyInit');
    try {
      return super.lazyInit();
    } finally {
      _$_PaginationViewControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  T removeElementByIndex(int index) {
    final _$actionInfo =
        _$_PaginationViewControllerBaseActionController.startAction(
            name: '_PaginationViewControllerBase.removeElementByIndex');
    try {
      return super.removeElementByIndex(index);
    } finally {
      _$_PaginationViewControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  bool removeElement(T element) {
    final _$actionInfo = _$_PaginationViewControllerBaseActionController
        .startAction(name: '_PaginationViewControllerBase.removeElement');
    try {
      return super.removeElement(element);
    } finally {
      _$_PaginationViewControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addElement(T element) {
    final _$actionInfo = _$_PaginationViewControllerBaseActionController
        .startAction(name: '_PaginationViewControllerBase.addElement');
    try {
      return super.addElement(element);
    } finally {
      _$_PaginationViewControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addAllElements(Iterable<T> iterable) {
    final _$actionInfo = _$_PaginationViewControllerBaseActionController
        .startAction(name: '_PaginationViewControllerBase.addAllElements');
    try {
      return super.addAllElements(iterable);
    } finally {
      _$_PaginationViewControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
shouldShowLoadmore: ${shouldShowLoadmore}
    ''';
  }
}
