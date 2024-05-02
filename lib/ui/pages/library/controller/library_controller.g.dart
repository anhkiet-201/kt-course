// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$LibraryController on _LibraryControllerBase, Store {
  late final _$_loadingListAtom =
      Atom(name: '_LibraryControllerBase._loadingList', context: context);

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

  late final _$playAsyncAction =
      AsyncAction('_LibraryControllerBase.play', context: context);

  @override
  Future<void> play(PlayList playList) {
    return _$playAsyncAction.run(() => super.play(playList));
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
