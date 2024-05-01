// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_playlist_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CreatePlaylistController on _CreatePlaylistControllerBase, Store {
  late final _$_isLoadingAtom =
      Atom(name: '_CreatePlaylistControllerBase._isLoading', context: context);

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

  late final _$_isvalidAtom =
      Atom(name: '_CreatePlaylistControllerBase._isvalid', context: context);

  bool get isvalid {
    _$_isvalidAtom.reportRead();
    return super._isvalid;
  }

  @override
  bool get _isvalid => isvalid;

  @override
  set _isvalid(bool value) {
    _$_isvalidAtom.reportWrite(value, super._isvalid, () {
      super._isvalid = value;
    });
  }

  late final _$createPlaylistAsyncAction = AsyncAction(
      '_CreatePlaylistControllerBase.createPlaylist',
      context: context);

  @override
  Future<void> createPlaylist() {
    return _$createPlaylistAsyncAction.run(() => super.createPlaylist());
  }

  late final _$_CreatePlaylistControllerBaseActionController =
      ActionController(name: '_CreatePlaylistControllerBase', context: context);

  @override
  dynamic _initialize() {
    final _$actionInfo = _$_CreatePlaylistControllerBaseActionController
        .startAction(name: '_CreatePlaylistControllerBase._initialize');
    try {
      return super._initialize();
    } finally {
      _$_CreatePlaylistControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
