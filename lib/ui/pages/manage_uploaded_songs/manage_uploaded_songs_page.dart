import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/hero_animation_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/core/services/model/song/song.dart';
import 'package:kt_course/ui/pages/manage_uploaded_songs/controller/manage_uploaded_songs_controller.dart';
import 'package:kt_course/ui/widgets/app_bar/app_bar.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/card/song_uploaded_card.dart';
import 'package:kt_course/ui/widgets/pagination_view/controller/pagination_view_controller.dart';
import 'package:kt_course/ui/widgets/pagination_view/pagination_view.dart';
import 'package:kt_course/ui/widgets/sheet/action_sheet_item.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class ManageUploadedSongsPage extends StatelessWidget
    with ControllerProvider<ManageUploadedSongsController> {
  const ManageUploadedSongsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(titleText: 'Manage uploaded songs'),
      body: PaginationView(
        controller: controller(context).paginationController,
        listItemBuilder: (BuildContext ctx, int index, Song data) {
          return GestureDetector(
            onTap: () => controller(context).showAction(data),
            child: SizedBox(
              height: 100,
              width: context.width,
              child: SongUploadedItem(song: data),
            ).animate().fade(duration: 500.ms),
          );
        },
      ),
    );
  }
}
