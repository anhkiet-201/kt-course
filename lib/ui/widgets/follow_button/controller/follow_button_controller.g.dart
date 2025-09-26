// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follow_button_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$FollowButtonController on _FollowButtonControllerBase, Store {
  Computed<bool>? _$isFollowedComputed;

  @override
  bool get isFollowed =>
      (_$isFollowedComputed ??= Computed<bool>(() => super.isFollowed,
              name: '_FollowButtonControllerBase.isFollowed'))
          .value;

  late final _$_isInittalizingAtom = Atom(
      name: '_FollowButtonControllerBase._isInittalizing', context: context);

  bool get isInittalizing {
    _$_isInittalizingAtom.reportRead();
    return super._isInittalizing;
  }

  @override
  bool get _isInittalizing => isInittalizing;

  @override
  set _isInittalizing(bool value) {
    _$_isInittalizingAtom.reportWrite(value, super._isInittalizing, () {
      super._isInittalizing = value;
    });
  }

  late final _$_isLoadingAtom =
      Atom(name: '_FollowButtonControllerBase._isLoading', context: context);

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

  late final _$_followAtom =
      Atom(name: '_FollowButtonControllerBase._follow', context: context);

  @override
  Follow? get _follow {
    _$_followAtom.reportRead();
    return super._follow;
  }

  @override
  set _follow(Follow? value) {
    _$_followAtom.reportWrite(value, super._follow, () {
      super._follow = value;
    });
  }

  late final _$_initalizeAsyncAction =
      AsyncAction('_FollowButtonControllerBase._initalize', context: context);

  @override
  Future _initalize() {
    return _$_initalizeAsyncAction.run(() => super._initalize());
  }

  late final _$followOrUnFollowAsyncAction = AsyncAction(
      '_FollowButtonControllerBase.followOrUnFollow',
      context: context);

  @override
  Future<void> followOrUnFollow() {
    return _$followOrUnFollowAsyncAction.run(() => super.followOrUnFollow());
  }

  @override
  String toString() {
    return '''
isFollowed: ${isFollowed}
    ''';
  }
}
