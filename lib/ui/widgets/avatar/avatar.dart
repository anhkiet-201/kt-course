import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/core/model/artist/artist.dart';
import 'package:kt_course/core/model/user/user.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';

class Avatar extends StatelessWidget with AuthControllerProvider {
  const Avatar({
    super.key,
    this.radius = 50,
    this.size,
  }) : _url = null;

  Avatar.user({
    super.key,
    this.radius = 50,
    this.size,
    required User user,
  }) : _url = user.avatar ?? '';

  Avatar.artist({
    super.key,
    this.radius = 50,
    this.size,
    required Artist artist,
  }) : _url = artist.thumbnail;

  final double radius;
  final String? _url;
  final double? size;
  @override
  Widget build(BuildContext context) {
    return Observer(builder: (_) {
      return SImage(
        url: _url ?? authController.user?.avatar,
        width: size,
        height: size,
        errorView: _error,
        borderRadius: BorderRadius.circular(radius),
      );
    });
  }

  Widget get _error => Builder(builder: (context) {
        return SizedBox(
          width: size,
          height: size,
          child: Icon(
            Icons.person,
            size: size ?? 30,
            color: context.color.primary,
          ),
        );
      });
}
