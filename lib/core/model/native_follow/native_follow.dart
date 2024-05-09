import 'package:kt_course/core/model/artist/artist.dart';
import 'package:kt_course/core/model/follow/follow.dart';
import 'package:kt_course/core/model/user/user.dart';

class NativeFollow<T> {
  String get id => _follow.id;
  String get followId => _follow.followId;
  FollowType get type => _follow.type;
  int get time => _follow.time;
  FollowProfile<T> get profile => _followProfile;

  final Follow _follow;
  final FollowProfile<T> _followProfile;

  const NativeFollow({
    required Follow follow,
    required FollowProfile<T> followProfile,
  })  : _follow = follow,
        _followProfile = followProfile;
}

abstract interface class FollowProfile<T> {
  final T data;
  const FollowProfile({required this.data});
}

class UserFollowProfile extends FollowProfile<User> {
  const UserFollowProfile({required super.data});
}

class ArtistFollowProfile extends FollowProfile<Artist> {
  const ArtistFollowProfile({required super.data});
}
