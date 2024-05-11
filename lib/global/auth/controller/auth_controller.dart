// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/data/local/hive_storage/local_storage_provider.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/artist/artist.dart';
import 'package:kt_course/core/model/gender/gender.dart';
import 'package:kt_course/core/model/user/user.dart';
import 'package:kt_course/core/model/user_subscription/user_subscription.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_repository_provider.dart';
import 'package:kt_course/global/auth/repository/auth_repository.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/global/tabbar/tab_bar_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';

part 'auth_controller.g.dart';

class AuthController = _AuthControllerBase with _$AuthController;

abstract class _AuthControllerBase extends BaseController
    with
        Store,
        AuthRepositoryProvider,
        TabBarControllerProvider,
        ApiRepositoryProvider,
        LocalStorageProvider,
        PlayerControllerProvider {
  final StreamController<User?> onUserChange = StreamController.broadcast();
  StreamSubscription? _cancelable;
  bool _previousNullEvent = false;

  _AuthControllerBase() {
    /// Navigate the screen based on authentication status
    onUserChange.stream.listen((event) {
      if (event != null) {
        nav.toHome();
        /// Re-sync user data if it has change on Firestore
        _cancelable = authRepository.onUserDataChange.listen((user) {
          if (user != null && user != _user) {
            log.i('User data has change!');
            syncUser(syncWithUpdateState: false);
          }
        });
        log.d('Login with: ${event.toJson()}');
      } else {
        /// Cancel listen stream if user is logout
        if(_previousNullEvent) return;
        _cancelable?.cancel();
        nav.toOnBoading();
        log.d('Not login!');
      }
      _previousNullEvent = event == null;
    });
  }

  @computed
  bool get isLogined => _user != null;

  @computed
  bool get isArtist => _artist != null;

  @readonly
  late User? _user = authRepository.user;

  @readonly
  Artist? _artist;

  @readonly
  bool _isSyncing = false;

  @computed
  bool get isPremium {
    var now = DateTime.now().millisecondsSinceEpoch;
    return (_user?.subscription?.expiredDate ?? 0) >= now &&
        _user?.subscription?.paidStatus == PaidStatus.paid;
  }

  LoginMethodProvider? _loginMethodProvider;
  LoginMethodProvider? get loginMethod => _loginMethodProvider;

  @action
  void _listenUserChange() {
    
  }

  @action
  Future<void> signInWithGoogle() async {
    try {
      _loginMethodProvider = GoogleLoginProvider();
    } catch (error) {
      log.e(error);
      nav.showSnackBar(error: error);
    }
    await _handleSignIn();
  }

  @action
  signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    _loginMethodProvider = EmailAndPasswordLoginProvider(
      email: email,
      password: password,
    );
    await _handleSignIn();
  }

  @action
  Future<void> _handleSignIn() async {
    try {
      if (_loginMethodProvider == null) {
        nav.showSnackBar(message: 'Login provider is not support!');
        return;
      }
      await authRepository.signIn(_loginMethodProvider!);
      log.d('Login successfull');
    } catch (error) {
      log.e(error);
      nav.showSnackBar(error: error);
      _loginMethodProvider = null;
    }
  }

  @action
  Future<void> signUp(
      {required String email,
      required String password,
      required String name,
      required String age,
      required Gender? gender}) async {
    try {
      await authRepository.signUp(
          email: email,
          password: password,
          name: name,
          age: int.tryParse(age) ?? 0,
          gender: gender);
    } catch (e) {
      log.e(e);
      nav.showSnackBar(error: e);
    }
  }

  @action
  Future<void> syncUser({bool syncWithUpdateState = true}) async {
    _isSyncing = true;
    await authRepository.sync();
    _user = authRepository.user;
    if (_user != null) {
      _syncArtistData();
    }
    _isSyncing = false;
    if(syncWithUpdateState) {
      onUserChange.sink.add(_user);
    }
  }

  @action
  Future<void> _syncArtistData() async {
    if(_user?.artistId == null) return;
    _artist = await apiRepository.getArtistProfileById(id: _user?.artistId ?? '');
  }

  @action
  Future<void> logout({bool allDevices = false}) async {
    try {
      log.d('Start logout');
      await authRepository.signOut();
      tabbarController.reset();
      playerController.reset();
    } catch (e) {
      log.e(e);
      nav.showSnackBar(error: e);
    }
  }

  Future<void> sendEmailReset({String? email}) async {
    try {
      log.d('Send email reset password');
      await authRepository.resetPassword(email: email ?? _user?.email ?? '');
    } catch (e) {
      log.e(e);
      nav.showSnackBar(error: e);
    }
  }

  Future<String?> getEmailReset({String? code}) async {
    if (code == null) return _user?.email;
    try {
      return await authRepository.getEmailFromOobCode(code);
    } catch (e) {
      log.e(e);
      nav.showSnackBar(error: e);
      rethrow;
    }
  }

  Future<void> confirmNewPassword(
      {required String code, required String newPassword}) async {
    try {
      log.d('Reset new password');
      await authRepository.updatePassword(
        code: code,
        newPassword: newPassword,
      );
    } catch (e) {
      log.e(e);
      nav.showSnackBar(error: e);
    }
  }

  @override
  FutureOr onDispose() {}
}
