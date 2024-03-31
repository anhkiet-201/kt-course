import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/core/services/model/artist/artist.dart';
import 'package:kt_course/core/services/model/user/user.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';

class Avatar extends StatelessWidget with AuthControllerProvider {
  const Avatar({super.key, this.radius = 50}) : _url = null;

  Avatar.user({super.key, this.radius = 50, required User user})
      : _url = user.avatar ?? '';

  Avatar.artist({super.key, this.radius = 50, required Artist artist})
      : _url = artist.thumbnail;
      
  final double radius;
  final String? _url;
  @override
  Widget build(BuildContext context) {
    return Observer(builder: (_) {
      return SImage(
        url: _url ?? authController.user?.avatar,
        borderRadius: BorderRadius.circular(radius),
      );
    });
  }
}
