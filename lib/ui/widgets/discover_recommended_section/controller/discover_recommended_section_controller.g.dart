// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discover_recommended_section_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$DiscoverRecommendedSectionController
    on _DiscoverRecommendedSectionControllerBase, Store {
  late final _$_isLoadingAtom = Atom(
      name: '_DiscoverRecommendedSectionControllerBase._isLoading',
      context: context);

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

  late final _$_dataAtom = Atom(
      name: '_DiscoverRecommendedSectionControllerBase._data',
      context: context);

  ObservableList<NativeSong> get data {
    _$_dataAtom.reportRead();
    return super._data;
  }

  @override
  ObservableList<NativeSong> get _data => data;

  @override
  set _data(ObservableList<NativeSong> value) {
    _$_dataAtom.reportWrite(value, super._data, () {
      super._data = value;
    });
  }

  late final _$_initializeAsyncAction = AsyncAction(
      '_DiscoverRecommendedSectionControllerBase._initialize',
      context: context);

  @override
  Future<void> _initialize(SongCondition condition) {
    return _$_initializeAsyncAction.run(() => super._initialize(condition));
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
