import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';
import 'package:kt_course/ui/widgets/upload/controller/upload_controller.dart';

class ImageUpload extends StatelessWidget {
  final UploadController controller;
  const ImageUpload({
    super.key,
    required this.controller,
    this.width = double.infinity,
    this.height = double.infinity,
  });
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      // constraints: BoxConstraints(
      //   maxWidth: context.width,
      // ),
      decoration: BoxDecoration(
        color: context.color.background,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: context.color.onBackground.withOpacity(0.3)),
      ),
      child: Observer(builder: (context) {
        return controller.isCompleted
            ? SImage(
                url: controller.url,
                fit: BoxFit.cover,
                width: width,
                height: height,
                borderRadius: BorderRadius.circular(5),
              )
            : SizedBox.square(
                dimension: height ?? width ?? (context.width * 0.5),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: SizedBox(
                      height: 10,
                      child: Observer(builder: (context) {
                        return LinearProgressIndicator(
                          value: controller.process,
                          borderRadius: BorderRadius.circular(5),
                        );
                      }),
                    ),
                  ),
                ),
              );
      }),
    );
  }
}
