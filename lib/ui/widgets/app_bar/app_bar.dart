import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/global/settings/settings_controller_provider.dart';

class CustomAppBar extends AppBar with SettingsControllerProvider {
  final String titleText;

  CustomAppBar({
    super.key,
    required this.titleText,
    super.elevation,
    super.actions,
    super.surfaceTintColor = Colors.transparent,
    List<String>? titleArgs,
  }) : super(
          title: Builder(builder: (context) {
            return Text(
              titleText.tr(
                context: context,
                args: titleArgs,
              ),
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            );
          }),
          centerTitle: true,
          leading: const CloseButton(),
        );
}
