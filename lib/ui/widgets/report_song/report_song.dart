import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/custom_textfield/custom_textfield.dart';
import 'package:kt_course/ui/widgets/report_song/controller/report_song_controller.dart';

class ReportSong extends StatelessWidget
    with ControllerProvider<ReportSongController> {
  const ReportSong({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CustomTextField(
            controller: ctrl.reasonController,
            hintText: 'Whats_wrong_with_this_song'.tr(),
          ),
          Observer(builder: (context) {
            return SButton(
              onPressed: ctrl.isReady ? ctrl.add : null,
              child: ctrl.isLoading
                  ? const SizedBox.square(
                      dimension: 12,
                      child: CircularProgressIndicator(),
                    )
                  : Text(
                      'report'.tr(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            );
          }),
        ],
      ),
    );
  }
}
