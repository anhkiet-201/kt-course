part of 'fire_functions_call.dart';

extension on FireFunctionsCall {
  HttpsCallable get _createStripeIfNeed =>
      _fireFunc.httpsCallable('createStripeIfNeed');
  HttpsCallable get _onPlaySongWithId =>
      _fireFunc.httpsCallable('onPlaySongWithId');
  HttpsCallable get _followById => _fireFunc.httpsCallableFromUrl('https://followbyid-khnbothp4q-uc.a.run.app');
  HttpsCallable get _unFollowById => _fireFunc.httpsCallable('unFollowById');
  HttpsCallable get _markNotificationsAsRead =>
      _fireFunc.httpsCallable('markNotificationsAsRead');
}
