import 'package:cloud_functions/cloud_functions.dart';
part 'fire_functions_define.dart';
class FireFunctionsCall {
  final _fireFunc = FirebaseFunctions.instance;

  Future<void> createStripeAccIfNeed() async {
    await _createStripeIfNeed.call();
  }

  Future<void> onPlaySongWithId(String songId) async {
    await _onPlaySongWithId.call({
      'songId': songId
    });
  }
}