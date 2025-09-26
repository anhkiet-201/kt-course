// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SearchController on _SearchControllerBase, Store {
  late final _$_shouldShowOptionsAtom =
      Atom(name: '_SearchControllerBase._shouldShowOptions', context: context);

  bool get shouldShowOptions {
    _$_shouldShowOptionsAtom.reportRead();
    return super._shouldShowOptions;
  }

  @override
  bool get _shouldShowOptions => shouldShowOptions;

  @override
  set _shouldShowOptions(bool value) {
    _$_shouldShowOptionsAtom.reportWrite(value, super._shouldShowOptions, () {
      super._shouldShowOptions = value;
    });
  }

  late final _$_shouldShowResultAtom =
      Atom(name: '_SearchControllerBase._shouldShowResult', context: context);

  bool get shouldShowResult {
    _$_shouldShowResultAtom.reportRead();
    return super._shouldShowResult;
  }

  @override
  bool get _shouldShowResult => shouldShowResult;

  @override
  set _shouldShowResult(bool value) {
    _$_shouldShowResultAtom.reportWrite(value, super._shouldShowResult, () {
      super._shouldShowResult = value;
    });
  }

  late final _$_isLoadingAtom =
      Atom(name: '_SearchControllerBase._isLoading', context: context);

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

  late final _$_isFocusingAtom =
      Atom(name: '_SearchControllerBase._isFocusing', context: context);

  bool get isFocusing {
    _$_isFocusingAtom.reportRead();
    return super._isFocusing;
  }

  @override
  bool get _isFocusing => isFocusing;

  @override
  set _isFocusing(bool value) {
    _$_isFocusingAtom.reportWrite(value, super._isFocusing, () {
      super._isFocusing = value;
    });
  }

  late final _$_dataAtom =
      Atom(name: '_SearchControllerBase._data', context: context);

  ObserverList<SearchListItem<dynamic>> get data {
    _$_dataAtom.reportRead();
    return super._data;
  }

  @override
  ObserverList<SearchListItem<dynamic>> get _data => data;

  @override
  set _data(ObserverList<SearchListItem<dynamic>> value) {
    _$_dataAtom.reportWrite(value, super._data, () {
      super._data = value;
    });
  }

  late final _$_tagsAtom =
      Atom(name: '_SearchControllerBase._tags', context: context);

  ObservableList<TagsMetaData> get tags {
    _$_tagsAtom.reportRead();
    return super._tags;
  }

  @override
  ObservableList<TagsMetaData> get _tags => tags;

  @override
  set _tags(ObservableList<TagsMetaData> value) {
    _$_tagsAtom.reportWrite(value, super._tags, () {
      super._tags = value;
    });
  }

  late final _$_isLoadingTagsAtom =
      Atom(name: '_SearchControllerBase._isLoadingTags', context: context);

  bool get isLoadingTags {
    _$_isLoadingTagsAtom.reportRead();
    return super._isLoadingTags;
  }

  @override
  bool get _isLoadingTags => isLoadingTags;

  @override
  set _isLoadingTags(bool value) {
    _$_isLoadingTagsAtom.reportWrite(value, super._isLoadingTags, () {
      super._isLoadingTags = value;
    });
  }

  late final _$_initalizeAsyncAction =
      AsyncAction('_SearchControllerBase._initalize', context: context);

  @override
  Future _initalize() {
    return _$_initalizeAsyncAction.run(() => super._initalize());
  }

  late final _$_SearchControllerBaseActionController =
      ActionController(name: '_SearchControllerBase', context: context);

  @override
  dynamic _onSearchInput() {
    final _$actionInfo = _$_SearchControllerBaseActionController.startAction(
        name: '_SearchControllerBase._onSearchInput');
    try {
      return super._onSearchInput();
    } finally {
      _$_SearchControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  dynamic backToRecommended() {
    final _$actionInfo = _$_SearchControllerBaseActionController.startAction(
        name: '_SearchControllerBase.backToRecommended');
    try {
      return super.backToRecommended();
    } finally {
      _$_SearchControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  dynamic clearSearchInput() {
    final _$actionInfo = _$_SearchControllerBaseActionController.startAction(
        name: '_SearchControllerBase.clearSearchInput');
    try {
      return super.clearSearchInput();
    } finally {
      _$_SearchControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
