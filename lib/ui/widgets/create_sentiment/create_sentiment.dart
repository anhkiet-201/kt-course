import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/iterable_extension.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/widgets/avatar/avatar.dart';
import 'package:iconsax/iconsax.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/create_sentiment/controller/create_sentiment_controller.dart';
import 'package:kt_course/ui/widgets/sentiment_song_media/sentiment_song_media.dart';
import 'package:kt_course/ui/widgets/upload/image/image_upload.dart';

class CreateSentiment extends StatelessWidget
    with ControllerProvider<CreateSentimentController>, AuthControllerProvider {
  const CreateSentiment({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return WillPopScope(
      onWillPop: () async {
        if (!ctrl.cancelable) {
          return await nav.showDialog<bool>(_dialog) ?? false;
        }
        return true;
      },
      child: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: _body,
        ),
        bottomNavigationBar: _actionBar,
      ),
    );
  }

  Widget get _body => Builder(builder: (context) {
        return SizedBox(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox.square(dimension: 40, child: Avatar()),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16, top: 6),
                        child: Column(
                          children: [
                            _name,
                            _contentEdit,
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _mediaPreview,
              _addMediaBar,
            ],
          ),
        );
      });

  Widget get _actionBar => Observer(builder: (context) {
        final ctrl = controller(context);
        return Visibility(
          visible: !ctrl.cancelable,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                const Spacer(),
                SButton(
                  style: SButtonStyle.wrapItem,
                  expand: false,
                  onPressed: ctrl.post,
                  child: Container(
                    height: 45,
                    width: 80,
                    decoration: BoxDecoration(
                      color: context.color.primary,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    alignment: Alignment.center,
                    child: ctrl.isLoading
                        ? SizedBox.square(
                            dimension: 14,
                            child: CircularProgressIndicator(
                              color: context.color.onBackground,
                            ),
                          )
                        : const Text(
                            'Post',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        );
      });

  Widget get _name => Builder(builder: (context) {
        return Row(
          children: [
            Text(
              authController.user?.name ?? '',
              style: context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );
      });

  Widget get _contentEdit => Builder(builder: (context) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(
                    left: BorderSide(
                      color: context.color.onBackground.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: TextFormField(
                    maxLines: null,
                    controller: controller(context).contentController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'your_sentiment'.tr(context: context),
                      hintStyle: context.textTheme.titleMedium?.copyWith(
                        color: context.color.onBackground.withOpacity(0.7),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      });

  Widget get _mediaPreview => Column(
        children: [
          _imagesPreview,
          _songPreview,
        ],
      );

  Widget get _imagesPreview => Observer(builder: (context) {
        final ctrl = controller(context);
        return Visibility(
          visible: ctrl.uploadImages.isNotEmpty,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(
              left: 68,
              right: 12,
              top: 8,
              bottom: 8,
            ),
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ctrl.uploadImages
                  .map(
                    (e) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Stack(
                        children: [
                          SizedBox(
                            height: 250,
                            child: ImageUpload(
                              width: null,
                              height: null,
                              controller: e,
                            ),
                          ),
                          Positioned(
                            top: 10,
                            right: 10,
                            child: GestureDetector(
                              onTap: () => ctrl.removeImage(e),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: context.color.onBackground
                                      .withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  Icons.close_rounded,
                                  color: context.color.onBackground
                                      .withOpacity(0.7),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        );
      });

  Widget get _songPreview => Observer(
        builder: ((context) {
          final ctrl = controller(context);
          return Visibility(
            visible: ctrl.audioEditResult != null,
            child: Padding(
              padding: const EdgeInsets.only(
                left: 72,
                right: 16,
                top: 8,
                bottom: 8,
              ),
              child: ctrl.audioEditResult != null
                  ? Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              ctrl.openEditor(
                                nativeSong: ctrl.audioEditResult!.nativeSong,
                                start: ctrl.startProgress,
                                end: ctrl.endProgress,
                              );
                            },
                            child: SentimentSongMediaWidget(
                              nativeSong: ctrl.audioEditResult!.nativeSong,
                              start: ctrl.audioEditResult!.start,
                              end: ctrl.audioEditResult!.end,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        SButton(
                          expand: false,
                          onPressed: ctrl.removeSong,
                          style: SButtonStyle.normal,
                          child: Icon(
                            Icons.close,
                            color: context.color.onBackground.withOpacity(0.5),
                          ),
                        )
                      ],
                    )
                  : null,
            ),
          );
        }),
      );

  Widget get _addMediaBar => Builder(builder: (context) {
        final ctrl = controller(context);
        return Padding(
          padding: const EdgeInsets.only(
            left: 72,
            right: 16,
            top: 8,
            bottom: 8,
          ),
          child: Row(
            children: <Widget>[
              SButton(
                expand: false,
                onPressed: ctrl.pickImages,
                child: _buildMediaBarItem(
                  Iconsax.image,
                ),
              ),
              SButton(
                expand: false,
                onPressed: ctrl.selectSong,
                child: _buildMediaBarItem(
                  Iconsax.sound,
                ),
              ),
              // _buildMediaBarItem(Iconsax.sound),
            ]
                .interleavedInsert(
                  const SizedBox(
                    width: 8,
                  ),
                )
                .toList(),
          ),
        );
      });

  Widget _buildMediaBarItem(IconData icon) {
    return Builder(builder: (context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Icon(
          icon,
          color: context.color.onBackground.withOpacity(0.7),
        ),
      );
    });
  }

  Widget get _dialog => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'cancel_sentiment',
                style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ).tr(context: context),
              const Divider(),
              Row(
                children: [
                  Expanded(
                    child: SButton(
                      style: SButtonStyle.wrapItem,
                      onPressed: () {
                        nav.pop(result: true);
                      },
                      child: SizedBox(
                        height: 30,
                        child: Center(
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: context.color.error,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Divider(),
                  Expanded(
                    child: SButton(
                      style: SButtonStyle.wrapItem,
                      onPressed: () {
                        nav.pop(result: false);
                      },
                      child: const SizedBox(
                        height: 30,
                        child: Center(
                          child: Text(
                            'Continue',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        );
      });
}
