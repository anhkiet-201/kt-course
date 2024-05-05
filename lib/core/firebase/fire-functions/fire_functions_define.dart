part of 'fire_functions_call.dart';

extension on FireFunctionsCall {
  HttpsCallable get _createStripeIfNeed =>
      _fireFunc.httpsCallable('createStripeIfNeed');
  HttpsCallable get _onPlaySongWithId =>
      _fireFunc.httpsCallable('onPlaySongWithId');
}
