import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/ui/widgets/tags_input/controller/tags_input_controller.dart';

class TagsInput extends StatelessWidget {
  const TagsInput({
    super.key,
    required this.controller,
  });
  final TagsInputController controller;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
          border: Border.all(
              color: context.color.outline.withOpacity(0.5), width: 1),
          borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          Observer(builder: (context) {
            return controller.tags.isEmpty
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.only(
                      top: 16.0,
                      left: 16,
                      right: 16,
                    ),
                    child: Wrap(
                      spacing: 5,
                      runSpacing: 5,
                      children: [
                        for (int i = 0; i < controller.tags.length; i++)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 10),
                            decoration: BoxDecoration(
                                color: context.color.primary,
                                borderRadius: BorderRadius.circular(20)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                GestureDetector(
                                    onTap: () => controller.removeTag(
                                        controller.tags.elementAt(i)),
                                    child: Icon(
                                      Icons.clear_rounded,
                                      size: 14,
                                      color: context.color.onBackground,
                                    )),
                                const SizedBox(
                                  width: 6,
                                ),
                                Flexible(
                                  child: Text(
                                    '#${controller.tags.elementAt(i)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ).animate().shake(duration: 300.ms)
                      ],
                    ),
                  );
          }),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextFormField(
              controller: controller.tagsController,
              decoration: InputDecoration(
                hintText: 'enter_your_tags'.tr(),
                hintStyle: TextStyle(
                    color: context.color.onBackground.withOpacity(0.5)),
                border: InputBorder.none,
              ),
            ),
          )
        ],
      ),
    );
  }
}
