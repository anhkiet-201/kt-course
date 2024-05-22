// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_song_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ReportSongController on _ReportSongControllerBase, Store {
  late final _$_isReadyAtom =
      Atom(name: '_ReportSongControllerBase._isReady', context: context);

  bool get isReady {
    _$_isReadyAtom.reportRead();
    return super._isReady;
  }

  @override
  bool get _isReady => isReady;

  @override
  set _isReady(bool value) {
    _$_isReadyAtom.reportWrite(value, super._isReady, () {
      super._isReady = value;
    });
  }

  late final _$_isLoadingAtom =
      Atom(name: '_ReportSongControllerBase._isLoading', context: context);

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

  late final _$addAsyncAction =
      AsyncAction('_ReportSongControllerBase.add', context: context);

  @override
  Future<void> add() {
    return _$addAsyncAction.run(() => super.add());
  }

  late final _$_ReportSongControllerBaseActionController =
      ActionController(name: '_ReportSongControllerBase', context: context);

  @override
  dynamic _initalize() {
    final _$actionInfo = _$_ReportSongControllerBaseActionController
        .startAction(name: '_ReportSongControllerBase._initalize');
    try {
      return super._initalize();
    } finally {
      _$_ReportSongControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
