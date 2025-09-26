import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';

class ActionSheetItem extends StatelessWidget {
  final Widget leftIcon;
  final Widget item;
  final Widget? rightIcon;
  final Function()? onPressed;

  const ActionSheetItem.builder({
    super.key,
    required this.leftIcon,
    required this.item,
    this.rightIcon,
    required this.onPressed,
  });

  ActionSheetItem({
    super.key,
    required String text,
    required Widget icon,
    this.rightIcon,
    required this.onPressed,
  })  : leftIcon = icon,
        item = Builder(
          builder: (context) => Text(
            'edit'.tr(context: context),
            style: context.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        );

  @override
  Widget build(BuildContext context) {
    return SButton(
      style: SButtonStyle.text,
      onPressed: onPressed,
      child: SizedBox(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: leftIcon,
            ),
            Expanded(
              child: item,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: rightIcon ??
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: context.color.onBackground,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
