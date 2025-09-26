// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AuthController on _AuthControllerBase, Store {
  Computed<bool>? _$isLoginedComputed;

  @override
  bool get isLogined =>
      (_$isLoginedComputed ??= Computed<bool>(() => super.isLogined,
              name: '_AuthControllerBase.isLogined'))
          .value;
  Computed<bool>? _$isArtistComputed;

  @override
  bool get isArtist =>
      (_$isArtistComputed ??= Computed<bool>(() => super.isArtist,
              name: '_AuthControllerBase.isArtist'))
          .value;
  Computed<bool>? _$isPremiumComputed;

  @override
  bool get isPremium =>
      (_$isPremiumComputed ??= Computed<bool>(() => super.isPremium,
              name: '_AuthControllerBase.isPremium'))
          .value;

  late final _$_userAtom =
      Atom(name: '_AuthControllerBase._user', context: context);

  User? get user {
    _$_userAtom.reportRead();
    return super._user;
  }

  @override
  User? get _user => user;

  bool __userIsInitialized = false;

  @override
  set _user(User? value) {
    _$_userAtom.reportWrite(value, __userIsInitialized ? super._user : null,
        () {
      super._user = value;
      __userIsInitialized = true;
    });
  }

  late final _$_artistAtom =
      Atom(name: '_AuthControllerBase._artist', context: context);

  Artist? get artist {
    _$_artistAtom.reportRead();
    return super._artist;
  }

  @override
  Artist? get _artist => artist;

  @override
  set _artist(Artist? value) {
    _$_artistAtom.reportWrite(value, super._artist, () {
      super._artist = value;
    });
  }

  late final _$_isSyncingAtom =
      Atom(name: '_AuthControllerBase._isSyncing', context: context);

  bool get isSyncing {
    _$_isSyncingAtom.reportRead();
    return super._isSyncing;
  }

  @override
  bool get _isSyncing => isSyncing;

  @override
  set _isSyncing(bool value) {
    _$_isSyncingAtom.reportWrite(value, super._isSyncing, () {
      super._isSyncing = value;
    });
  }

  late final _$signInWithGoogleAsyncAction =
      AsyncAction('_AuthControllerBase.signInWithGoogle', context: context);

  @override
  Future<void> signInWithGoogle() {
    return _$signInWithGoogleAsyncAction.run(() => super.signInWithGoogle());
  }

  late final _$signInWithEmailAndPasswordAsyncAction = AsyncAction(
      '_AuthControllerBase.signInWithEmailAndPassword',
      context: context);

  @override
  Future signInWithEmailAndPassword(
      {required String email, required String password}) {
    return _$signInWithEmailAndPasswordAsyncAction.run(() =>
        super.signInWithEmailAndPassword(email: email, password: password));
  }

  late final _$_handleSignInAsyncAction =
      AsyncAction('_AuthControllerBase._handleSignIn', context: context);

  @override
  Future<void> _handleSignIn() {
    return _$_handleSignInAsyncAction.run(() => super._handleSignIn());
  }

  late final _$signUpAsyncAction =
      AsyncAction('_AuthControllerBase.signUp', context: context);

  @override
  Future<void> signUp(
      {required String email,
      required String password,
      required String name,
      required String age,
      required Gender? gender}) {
    return _$signUpAsyncAction.run(() => super.signUp(
        email: email,
        password: password,
        name: name,
        age: age,
        gender: gender));
  }

  late final _$syncUserAsyncAction =
      AsyncAction('_AuthControllerBase.syncUser', context: context);

  @override
  Future<void> syncUser({bool syncWithUpdateState = true}) {
    return _$syncUserAsyncAction
        .run(() => super.syncUser(syncWithUpdateState: syncWithUpdateState));
  }

  late final _$_syncArtistDataAsyncAction =
      AsyncAction('_AuthControllerBase._syncArtistData', context: context);

  @override
  Future<void> _syncArtistData() {
    return _$_syncArtistDataAsyncAction.run(() => super._syncArtistData());
  }

  late final _$logoutAsyncAction =
      AsyncAction('_AuthControllerBase.logout', context: context);

  @override
  Future<void> logout({bool allDevices = false}) {
    return _$logoutAsyncAction.run(() => super.logout(allDevices: allDevices));
  }

  late final _$_AuthControllerBaseActionController =
      ActionController(name: '_AuthControllerBase', context: context);

  @override
  void _listenUserChange() {
    final _$actionInfo = _$_AuthControllerBaseActionController.startAction(
        name: '_AuthControllerBase._listenUserChange');
    try {
      return super._listenUserChange();
    } finally {
      _$_AuthControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLogined: ${isLogined},
isArtist: ${isArtist},
isPremium: ${isPremium}
    ''';
  }
}
