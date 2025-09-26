// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/firebase/extensions/firebase_call.dart';
import 'package:kt_course/core/firebase/fire_store/fire_pagination.dart';
import 'package:kt_course/core/model/song/song.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/ui/widgets/card/song_uploaded_card.dart';
import 'package:kt_course/ui/widgets/pagination_view/controller/pagination_view_controller.dart';
import 'package:kt_course/ui/widgets/sheet/action_sheet_item.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'manage_uploaded_songs_controller.g.dart';

class ManageUploadedSongsController = _ManageUploadedSongsControllerBase
    with _$ManageUploadedSongsController;

abstract class _ManageUploadedSongsControllerBase extends BaseController
    with Store, ApiRepositoryProvider {
  late final PaginationViewController<Song, Song> paginationController;

  _ManageUploadedSongsControllerBase() {
    _initialize();
  }

  _initialize() {
    paginationController = PaginationViewController(
      paginationDataCallable: FirePaginationData(
        dataCallable: _loadData,
      ),
    );
  }

  Future<FirePagination<Song>> _loadData(CursorType<Song>? cursor) {
    return apiRepository.getAllUploadedSongs(cursor: cursor);
  }

  @action
  Future<void> showAction(Song song) async {
    nav.showConfirm(
      Builder(builder: (context) {
        return Column(
          children: [
            SongUploadedItem(song: song).animate().shake(duration: 300.ms),
            ActionSheetItem(
              text: 'Edit',
              icon: Icon(
                Icons.mode_edit_rounded,
                color: context.color.onBackground,
              ),
              onPressed: () {
                nav.toUploadMusic(song: song);
              },
            ),
            ActionSheetItem.builder(
              item: Text(
                'Delete',
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.redAccent,
                ),
              ),
              leftIcon: const Icon(
                Icons.delete_rounded,
                color: Colors.redAccent,
              ),
              rightIcon: const SizedBox.shrink(),
              onPressed: () async {
                nav.pop();
                final result =
                    await nav.toConfirmDeleteSongSheet<bool>(song: song);
                if (result ?? false) {
                  paginationController.removeElement(song);
                  nav.showSnackBar(message: '${song.name} has been deleted!');
                }
              },
            ),
            const SizedBox(
              height: 20,
            )
          ],
        );
      }),
    );
  }

  @override
  FutureOr onDispose() {}
}
