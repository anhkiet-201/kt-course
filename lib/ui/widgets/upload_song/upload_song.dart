import 'package:audioplayers/audioplayers.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/ui/widgets/bouncing_tap_wrapper/bouncing_tap_wrapper.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/custom_textfield/custom_textfield.dart';
import 'package:kt_course/ui/widgets/tags_input/tags_input.dart';
import 'package:kt_course/ui/widgets/upload/image/image_upload.dart';
import 'package:kt_course/ui/widgets/upload/song/song_upload_preview.dart';
import 'package:kt_course/ui/widgets/upload_song/controller/upload_song_controller.dart';

class UploadSong extends StatelessWidget
    with ControllerProvider<UploadSongController> {
  const UploadSong({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _coverPicker,
            _inputSongName,
            _audioPicker,
            _inputSongDescription,
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TagsInput(controller: controller(context).tagsInputController),
            ),
            _button,
          ],
        ),
      ),
    );
  }

  SizedBox get _coverPicker => SizedBox.square(
        dimension: 200,
        child: Observer(builder: (context) {
          final ctrl = controller(context);
          if (!ctrl.isPickedImage) {
            return SButton(
              onPressed: ctrl.pickImage,
              style: SButtonStyle.wrapItem,
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(
                      color: context.color.onBackground.withOpacity(0.3),
                    ),
                    borderRadius: BorderRadius.circular(5)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_a_photo_rounded,
                      color: context.color.onBackground.withOpacity(0.3),
                    ),
                    Text(
                      'add_a_photo'.tr(),
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.color.onBackground.withOpacity(0.3),
                      ),
                    )
                  ],
                ),
              ),
            );
          }
          return Stack(
            alignment: Alignment.bottomRight,
            children: [
              ImageUpload(
                controller: ctrl.imageUploadController,
              ),
              Positioned(
                bottom: 10,
                right: 10,
                child: SizedBox.square(
                  dimension: 50,
                  child: SButton(
                      onPressed: ctrl.clearPickedImage,
                      style: SButtonStyle.filled,
                      expand: false,
                      child: Icon(
                        Icons.close_rounded,
                        color: context.color.onBackground,
                      )),
                ),
              )
            ],
          );
        }),
      );

  Widget get _inputSongName => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'song_name'.tr(),
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              CustomTextField(
                controller: controller(context).nameController,
                maxLines: 1,
              ),
            ],
          ),
        );
      });

  Widget get _audioPicker => SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Observer(builder: (context) {
            final ctrl = controller(context);
            return ctrl.isPickedAudio
                ? Row(
                    children: [
                      SizedBox.square(
                        dimension: 18,
                        child: Observer(builder: (context) {
                          return ctrl.isPickedAudio &&
                                  ctrl.uploadController.isUploading
                              ? const CircularProgressIndicator(
                                  strokeCap: StrokeCap.round,
                                )
                              : StreamBuilder<PlayerState>(
                                  stream:
                                      ctrl.previewPlayer.onPlayerStateChanged,
                                  builder: (context, snapshot) {
                                    return GestureDetector(
                                      onTap: ctrl.previewOrPause,
                                      child: Icon(
                                        switch (snapshot.data) {
                                          PlayerState.playing =>
                                            Icons.pause_circle_filled_rounded,
                                          _ => Icons.play_circle_fill_rounded,
                                        },
                                        color: context.color.primary,
                                      ),
                                    );
                                  });
                        }),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Expanded(
                        child: SongUpload(controller: ctrl.uploadController),
                      ),
                      BouncingTapWaraper(
                        child: GestureDetector(
                          onTap: ctrl.clearPickedAudio,
                          child: Icon(
                            Icons.clear_rounded,
                            color: context.color.onBackground,
                          ),
                        ),
                      ),
                    ],
                  )
                : BouncingTapWaraper(
                    child: GestureDetector(
                      onTap: () => ctrl.pickAudio(),
                      child: Container(
                        margin: const EdgeInsets.all(16),
                        width: double.infinity,
                        height: 50,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: context.color.onBackground.withOpacity(0.5),
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add,
                              color:
                                  context.color.onBackground.withOpacity(0.5),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text(
                              'add_a_audio_file'.tr(),
                              style: TextStyle(
                                color:
                                    context.color.onBackground.withOpacity(0.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
          }),
        ),
      );

  Widget get _button => Observer(builder: (context) {
        final ctrl = controller(context);
        return SButton(
          padding: const EdgeInsets.all(16),
          onPressed: ctrl.isValid ? ctrl.submit : null,
          child: Text('submit'.tr()),
        );
      });

  Widget get _inputSongDescription => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'song_description'.tr(),
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              CustomTextField(
                controller: controller(context).descriptionController,
              ),
            ],
          ),
        );
      });
}
