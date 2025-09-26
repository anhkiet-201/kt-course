import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/confirm_delete_song/controller/confirm_delete_song_controller.dart';
import 'package:kt_course/ui/widgets/custom_textfield/custom_textfield.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class ConfirmDeleteSong extends StatelessWidget
    with ControllerProvider<ConfirmDeleteSongController> {
  const ConfirmDeleteSong({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Observer(builder: (context) {
      return Scaffold(
        body: ctrl.isLoading
            ? _loading
            : Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Builder(builder: (context) {
                      final text =
                          'enter_confirm_to_proceed'.tr(context: context);
                      return Text.rich(
                        TextSpan(
                          children: text.split('\\').map(
                            (e) {
                              if (e.contains('\'')) {
                                return TextSpan(
                                  text: e,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                );
                              }
                              return TextSpan(
                                text: e,
                              );
                            },
                          ).toList(),
                        ),
                        style: context.textTheme.titleMedium,
                      );
                    }),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomTextField(
                      controller: ctrl.confirmInput,
                      hintText: 'confirm'.tr(),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'confirm_delete_note'.tr(),
                      style: context.textTheme.titleSmall?.copyWith(
                        color: context.color.error,
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    SButton(
                      onPressed: ctrl.confim,
                      child: Text(
                        'delete'.tr(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      );
    });
  }

  Widget get _loading => Builder(
        builder: (context) {
          return Center(
              child: LoadingAnimationWidget.newtonCradle(
                  color: context.color.onBackground, size: 50));
        },
      );
}
