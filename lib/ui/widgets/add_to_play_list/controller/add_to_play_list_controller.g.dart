// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_to_play_list_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AddToPlayListController on _AddToPlayListControllerBase, Store {
  Computed<List<PlayList>>? _$_playlistComputed;

  @override
  List<PlayList> get _playlist =>
      (_$_playlistComputed ??= Computed<List<PlayList>>(() => super._playlist,
              name: '_AddToPlayListControllerBase._playlist'))
          .value;
  Computed<List<PlayList>>? _$addedListComputed;

  @override
  List<PlayList> get addedList =>
      (_$addedListComputed ??= Computed<List<PlayList>>(() => super.addedList,
              name: '_AddToPlayListControllerBase.addedList'))
          .value;
  Computed<List<PlayList>>? _$notAddedListComputed;

  @override
  List<PlayList> get notAddedList => (_$notAddedListComputed ??=
          Computed<List<PlayList>>(() => super.notAddedList,
              name: '_AddToPlayListControllerBase.notAddedList'))
      .value;

  late final _$_loadingListAtom =
      Atom(name: '_AddToPlayListControllerBase._loadingList', context: context);

  ObservableSet<String> get loadingList {
    _$_loadingListAtom.reportRead();
    return super._loadingList;
  }

  @override
  ObservableSet<String> get _loadingList => loadingList;

  @override
  set _loadingList(ObservableSet<String> value) {
    _$_loadingListAtom.reportWrite(value, super._loadingList, () {
      super._loadingList = value;
    });
  }

  late final _$_isLoadingAtom =
      Atom(name: '_AddToPlayListControllerBase._isLoading', context: context);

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

  late final _$selectAsyncAction =
      AsyncAction('_AddToPlayListControllerBase.select', context: context);

  @override
  Future<void> select(PlayList playList) {
    return _$selectAsyncAction.run(() => super.select(playList));
  }

  late final _$removeAsyncAction =
      AsyncAction('_AddToPlayListControllerBase.remove', context: context);

  @override
  Future<void> remove(PlayList playList) {
    return _$removeAsyncAction.run(() => super.remove(playList));
  }

  @override
  String toString() {
    return '''
addedList: ${addedList},
notAddedList: ${notAddedList}
    ''';
  }
}
