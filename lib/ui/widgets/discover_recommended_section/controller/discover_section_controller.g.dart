// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discover_section_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$DiscoverSectionController on _DiscoverSectionControllerBase, Store {
  late final _$_isLoadingAtom =
      Atom(name: '_DiscoverSectionControllerBase._isLoading', context: context);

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

  late final _$_dataAtom =
      Atom(name: '_DiscoverSectionControllerBase._data', context: context);

  ObservableList<PlayableList> get data {
    _$_dataAtom.reportRead();
    return super._data;
  }

  @override
  ObservableList<PlayableList> get _data => data;

  @override
  set _data(ObservableList<PlayableList> value) {
    _$_dataAtom.reportWrite(value, super._data, () {
      super._data = value;
    });
  }

  late final _$_initializeAsyncAction = AsyncAction(
      '_DiscoverSectionControllerBase._initialize',
      context: context);

  @override
  Future<void> _initialize() {
    return _$_initializeAsyncAction.run(() => super._initialize());
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
