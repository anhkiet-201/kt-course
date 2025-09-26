import 'package:flutter/material.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/core/model/native_follow/native_follow.dart';
import 'package:kt_course/core/model/native_profile/native_profile.dart';
import 'package:kt_course/ui/widgets/avatar/avatar.dart';
import 'package:kt_course/ui/widgets/follow_button/controller/follow_button.dart';
import 'package:kt_course/ui/widgets/follow_view/controller/follow_view_controller.dart';
import 'package:kt_course/ui/widgets/pagination_view/pagination_view.dart';

class FollowView extends StatelessWidget
    with ControllerProvider<FollowViewController> {
  const FollowView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: PaginationView(
        controller: controller(context).paginationController,
        listItemBuilder: (_, __, follow) {
          return _buildFollowItem(follow);
        },
      ),
    );
  }

  Widget _buildFollowItem(NativeFollow follow) {
    final followId = follow.followId;
    final avatar = switch (follow.profile) {
      UserNativeProfile userProfile => Avatar.user(user: userProfile.data),
      ArtistNativeProfile artistProfile =>
        Avatar.artist(artist: artistProfile.data, size: 50,),
      _ => const SizedBox()
    };
    final name = switch (follow.profile) {
      UserNativeProfile userProfile => userProfile.data.name,
      ArtistNativeProfile artistProfile => artistProfile.data.name,
      _ => ''
    };
    return SizedBox(
      height: 50,
      child: Row(
        children: [
          avatar,
          const SizedBox(
            width: 8,
          ),
          Text(
            name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          FollowButton(
            id: followId,
            type: follow.type.name,
            style: FollowButonStyle.small,
          )
        ],
      ),
    );
  }
}
