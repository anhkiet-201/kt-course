// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$ProfileController on _ProfileControllerBase, Store {
  Computed<User?>? _$userComputed;

  @override
  User? get user => (_$userComputed ??= Computed<User?>(() => super.user,
          name: '_ProfileControllerBase.user'))
      .value;
  Computed<Artist?>? _$artistComputed;

  @override
  Artist? get artist =>
      (_$artistComputed ??= Computed<Artist?>(() => super.artist,
              name: '_ProfileControllerBase.artist'))
          .value;

  late final _$_userAtom =
      Atom(name: '_ProfileControllerBase._user', context: context);

  @override
  User? get _user {
    _$_userAtom.reportRead();
    return super._user;
  }

  @override
  set _user(User? value) {
    _$_userAtom.reportWrite(value, super._user, () {
      super._user = value;
    });
  }

  late final _$_artistAtom =
      Atom(name: '_ProfileControllerBase._artist', context: context);

  @override
  Artist? get _artist {
    _$_artistAtom.reportRead();
    return super._artist;
  }

  @override
  set _artist(Artist? value) {
    _$_artistAtom.reportWrite(value, super._artist, () {
      super._artist = value;
    });
  }

  late final _$_appBarBackgroundProgressAtom = Atom(
      name: '_ProfileControllerBase._appBarBackgroundProgress',
      context: context);

  double get appBarBackgroundProgress {
    _$_appBarBackgroundProgressAtom.reportRead();
    return super._appBarBackgroundProgress;
  }

  @override
  double get _appBarBackgroundProgress => appBarBackgroundProgress;

  @override
  set _appBarBackgroundProgress(double value) {
    _$_appBarBackgroundProgressAtom
        .reportWrite(value, super._appBarBackgroundProgress, () {
      super._appBarBackgroundProgress = value;
    });
  }

  late final _$_isLoadingAtom =
      Atom(name: '_ProfileControllerBase._isLoading', context: context);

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

  late final _$_initializeAsyncAction =
      AsyncAction('_ProfileControllerBase._initialize', context: context);

  @override
  Future _initialize() {
    return _$_initializeAsyncAction.run(() => super._initialize());
  }

  late final _$_ProfileControllerBaseActionController =
      ActionController(name: '_ProfileControllerBase', context: context);

  @override
  void _listenScroll() {
    final _$actionInfo = _$_ProfileControllerBaseActionController.startAction(
        name: '_ProfileControllerBase._listenScroll');
    try {
      return super._listenScroll();
    } finally {
      _$_ProfileControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
user: ${user},
artist: ${artist}
    ''';
  }
}
