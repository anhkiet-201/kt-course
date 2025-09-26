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

  Future<void> followById({required String type, required String id}) async {
    await _followById.call({
      'type': type,
      'followId': id
    });
  }

  Future<void> unFollowById({required String type, required String id}) async {
    await _unFollowById.call({
      'type': type,
      'id': id
    });
  }

  Future<void> markNotificationsAsRead({required String id}) async {
    await _markNotificationsAsRead.call({
      'id': id
    });
  }
}