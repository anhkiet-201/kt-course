import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/duration_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/ui/widgets/audio_editor/controller/audio_editor_controller.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';
import 'package:kt_course/ui/widgets/wave_progress/wave_progress.dart';

class AudioEditor extends StatelessWidget
    with ControllerProvider<AudioEditorController> {
  const AudioEditor({super.key});
  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [
          _songCard,
          const SizedBox(
            height: 50,
          ),
          _wave,
          Observer(builder: (context) {
            return RangeSlider(
              values: ctrl.rangeValues,
              min: 0,
              max: 100,
              onChanged: ctrl.onChanged,
            );
          }),
          const SizedBox(
            height: 50,
          ),
          SButton(
            onPressed: nav.pop,
            child: Text(
              'ok'.tr(),
            ),
          )
        ],
      ),
    );
  }

  Widget get _songCard => Builder(builder: (context) {
        final ctrl = controller(context);
        return Expanded(
          child: SButton(
            style: SButtonStyle.wrapItem,
            expand: false,
            onPressed: () {
              if (ctrl.isPlaying) {
                ctrl.stop();
              } else {
                ctrl.play();
              }
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 50, vertical: 24),
              width: context.width * 0.8,
              height: context.width * 0.1,
              decoration: BoxDecoration(
                color: context.color.onBackground.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 150,
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(
                              10,
                            ),
                          ),
                          child: SImage(
                            url: ctrl.song?.cover,
                            width: double.infinity,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              ctrl.song?.name ?? '',
                              style: context.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Observer(builder: (context) {
                        return ctrl.isAudioLoading
                            ? const SizedBox.square(
                                dimension: 75,
                                child: CircularProgressIndicator(),
                              )
                            : Icon(
                                ctrl.isPlaying
                                    ? Icons.stop_circle_rounded
                                    : Icons.play_circle_fill_rounded,
                                color: context.color.primary,
                                size: 75,
                              );
                      }),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      });

  Widget get _wave => Builder(builder: (context) {
        final ctrl = controller(context);
        return LayoutBuilder(builder: (context, constraint) {
          final maxWidth = constraint.maxWidth - 40;
          return Stack(
            alignment: Alignment.topCenter,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 25),
                child: Observer(builder: (context) {
                  return WaveProgress(
                    height: 25,
                    waveRate: 2,
                    startProgress: ctrl.rangeValues.start.toInt(),
                    endProgress: ctrl.rangeValues.end.toInt(),
                  );
                }),
              ),
              _playCursor(maxWidth),
              Observer(builder: (context) {
                return _cursor(ctrl.rangeValues.start, maxWidth);
              }),
              Observer(builder: (context) {
                return _cursor(ctrl.rangeValues.end, maxWidth);
              })
            ],
          );
        });
      });

  Widget _playCursor(double max) {
    return Observer(builder: (context) {
      final ctrl = controller(context);
      final progress =
          ctrl.duration == 0 ? 0 : ctrl.position.inMilliseconds / ctrl.duration;
      return Visibility(
        visible: ctrl.isPlaying,
        child: Positioned(
          left: progress * max,
          child: const Padding(
            padding: EdgeInsets.only(left: 20, right: 20, top: 25),
            child: DecoratedBox(
              decoration: BoxDecoration(color: Colors.white),
              child: SizedBox(
                height: 40,
                width: 2,
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _cursor(double progress, double max) {
    return Builder(builder: (context) {
      final ctrl = controller(context);
      final left = (progress / 100) * max;
      return Positioned(
        left: left,
        right: null,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          decoration: BoxDecoration(
            color: context.color.onBackground.withOpacity(0.2),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Text(
            Duration(milliseconds: ((progress / 100) * ctrl.duration).toInt())
                .toHms,
            style: context.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    });
  }
}
