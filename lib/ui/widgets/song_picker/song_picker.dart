import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/custom_textfield/custom_textfield.dart';
import 'package:kt_course/ui/widgets/pagination_view/pagination_view.dart';
import 'package:kt_course/ui/widgets/song_picker/controller/song_picker_controller.dart';
import 'package:kt_course/ui/widgets/song_picker_item/song_picker_item.dart';

class SongPicker extends StatelessWidget
    with ControllerProvider<SongPickerController> {
  const SongPicker({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = controller(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CustomTextField(
            controller: ctrl.searchController,
            focusNode: ctrl.focusNode,
            hintText: 'search_a_song'.tr(context: context),
          ),
          const SizedBox(
            height: 10,
          ),
          Expanded(
            child: PaginationView(
              controller: ctrl.paginationViewController,
              listItemBuilder: (_, __, song) {
                return SButton(
                  style: SButtonStyle.wrapItem,
                  expand: false,
                  onPressed: () => ctrl.select(song),
                  child: SongPickerItem(
                    nativeSong: song,
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
