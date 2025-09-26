import 'package:kt_course/core/model/follow/follow.dart';
import 'package:kt_course/core/model/native_profile/native_profile.dart';

class NativeFollow<T> {
  String get id => _follow.id;
  String get followId => _follow.followId;
  FollowType get type => _follow.type;
  int get time => _follow.time;
  NativeProfile<T> get profile => _followProfile;

  final Follow _follow;
  final NativeProfile<T> _followProfile;

  const NativeFollow({
    required Follow follow,
    required NativeProfile<T> followProfile,
  })  : _follow = follow,
        _followProfile = followProfile;
}
