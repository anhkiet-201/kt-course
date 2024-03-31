import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/ui/widgets/image/s_image.dart';
import 'package:kt_course/ui/widgets/upload/controller/upload_controller.dart';

class SongUpload extends StatelessWidget {
  final UploadController controller;
  const SongUpload({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.color.background,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Observer(builder: (context) {
        return AnimatedSwitcher(
          duration: Durations.medium1,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(controller.fileName),
                  SizedBox(
                    height: 20,
                    child: Observer(builder: (context) {
                      return Row(
                        children: [
                          Expanded(
                            child: LinearProgressIndicator(
                              value: controller.process,
                              minHeight: 10,
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          // const SizedBox(width: 5,),
                          // const SizedBox.square(dimension: 10, child: CircularProgressIndicator())
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
