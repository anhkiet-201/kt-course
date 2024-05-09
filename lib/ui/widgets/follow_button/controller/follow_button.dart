import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/follow_button/controller/follow_button_controller.dart';
import 'package:kt_course/ui/widgets/placeholder/s_placeholder.dart';
import 'package:provider/provider.dart';

class FollowButton extends StatelessWidget {
  const FollowButton({
    super.key,
    required this.id,
    required this.type,
  });
  final String id;
  final String type;

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) => FollowButtonController(id, type),
      child: const _FollowButton(),
    );
  }
}

class _FollowButton extends StatelessWidget
    with ControllerProvider<FollowButtonController> {
  const _FollowButton();

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Observer(builder: (_) {
      if (ctrl.isInittalizing) {
        return _placeHolder;
      }
      return SButton(
        onPressed: ctrl.isLoading ? null : ctrl.followOrUnFollow,
        child: ctrl.isLoading
            ? SizedBox.square(
                dimension: 12,
                child: CircularProgressIndicator(
                  color: context.color.onBackground,
                ))
            : Text(
                (ctrl.isFollowed ? 'un_follow' : 'follow_now').tr(),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
      );
    });
  }

  Widget get _placeHolder => Padding(
        padding: const EdgeInsets.all(2),
        child: SPlaceholder(
          height: 50,
          borderRadius: BorderRadius.circular(25),
        ),
      );
}
