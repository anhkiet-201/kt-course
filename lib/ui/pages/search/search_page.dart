import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/gen/assets.gen.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/pages/profile/controller/profile_controller.dart';
import 'package:kt_course/ui/pages/search/controller/search_controller.dart'
    as s;
import 'package:kt_course/ui/widgets/avatar/avatar.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/search_song_list_item/song_list_item.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';

class SearchPage extends StatelessWidget
    with ControllerProvider<s.SearchController>, PlayerControllerProvider {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, 100),
        child: SafeArea(
          child: _searchBar,
        ),
      ),
      body: Observer(builder: (context) {
        final ctrl = controller(context);
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: ctrl.isLoading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : _content,
        );
      }),
    );
  }

  Widget get _content => Observer(builder: (context) {
        final ctrl = controller(context);
        return SingleChildScrollView(
          controller: controller(context).scrollController,
          padding: EdgeInsets.only(
            top: 100,
            bottom: playerController.hasPlayer ? 90 : 0,
          ),
          child: ctrl.shouldShowResult ? _searchResult : _recommendedContent,
        );
      });

  Widget get _recommendedContent => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_recommendedSearch, _recommendedTags],
      );

  Widget get _searchResult => Observer(builder: (context) {
        final ctrl = controller(context);
        return ctrl.data.isEmpty
            ? _empty
            : Column(
                children: [
                  for (int i = 0; i < ctrl.data.length; i++)
                    _buildSearchItem(ctrl.data.elementAt(i))
                ],
              );
      });

  Widget get _empty => Builder(builder: (context) {
        return SizedBox(
          height: context.height * 0.7,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(Assets.lotties.emptySearch),
                Text(
                  'No result for \'${controller(context).searchController.text.trim()}\'.',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.color.onBackground.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
        );
      });

  Widget _buildSearchItem(s.SearchListItem item) {
    return switch (item) {
      s.SearchSongListItem songItem => _buildSongItem(songItem),
      s.SearchArtistListItem artistItem => _buildArtistItem(artistItem),
      s.SearchUserListItem userItem => _buildProfileItem(userItem),
      _ => const SizedBox.shrink()
    };
  }

  Widget _buildSongItem(s.SearchSongListItem songListItem) {
    return SongListItem(
      nativeSong: songListItem.item,
    );
  }

  Widget _buildArtistItem(s.SearchArtistListItem artistItem) {
    return SButton(
      style: SButtonStyle.wrapItem,
      onPressed: () {
        nav.toProfile(profile: ArtistProfile(artist: artistItem.item));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Colors.transparent,
          ),
          child: SizedBox(
            height: 50,
            child: Row(
              children: [
                Avatar.artist(artist: artistItem.item),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        artistItem.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'artist'.tr(),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileItem(s.SearchUserListItem userItem) {
    return SButton(
      style: SButtonStyle.wrapItem,
      onPressed: () {
        nav.toProfile(profile: UserProfile(user: userItem.item));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: DecoratedBox(
          decoration: const BoxDecoration(color: Colors.transparent),
          child: SizedBox(
            height: 50,
            child: Row(
              children: [
                Avatar.user(user: userItem.item),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        userItem.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'profile'.tr(),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        text.tr(),
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget get _searchBar => Builder(builder: (context) {
        return Container(
          height: 50,
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
              color: context.color.background,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                    offset: const Offset(-1, 1),
                    color: context.color.shadow.withOpacity(0.2),
                    blurRadius: 2,
                    spreadRadius: 1)
              ]),
          child: TextFormField(
            controller: controller(context).searchController,
            focusNode: controller(context).focusNode,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'search'.tr(),
                hintStyle: TextStyle(
                    color: context.color.onBackground.withOpacity(0.8)),
                prefixIcon: Observer(builder: (context) {
                  final ctrl = controller(context);
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: ctrl.isLoading
                        ? SizedBox(
                            child:
                                LoadingAnimationWidget.horizontalRotatingDots(
                                    color: context.color.onBackground,
                                    size: 24),
                          )
                        : GestureDetector(
                            onTap: ctrl.backToRecommended,
                            child: const Icon(Icons.arrow_back_rounded),
                          ),
                  );
                }),
                suffixIcon: Observer(builder: (context) {
                  final ctrl = controller(context);
                  return GestureDetector(
                    onTap: () {
                      ctrl.clearSearchInput();
                    },
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: ctrl.shouldShowOptions
                          ? const Icon(Icons.close_rounded)
                          : const SizedBox(),
                    ),
                  );
                })),
          ),
        );
      });

  Widget get _recommendedSearch => Observer(builder: (context) {
        final ctrl = controller(context);
        return Visibility(
          visible: ctrl.recentlySearchedkeywords.value.isNotEmpty,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _label('recently_searched_keywords'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  runSpacing: 8,
                  spacing: 9,
                  children: [
                    for (int i = 0;
                        i < ctrl.recentlySearchedkeywords.value.length;
                        i++)
                      SButton(
                        style: SButtonStyle.wrapItem,
                        expand: false,
                        onPressed: () {
                          ctrl.onTapKeyword(
                              ctrl.recentlySearchedkeywords.value[i]);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: context.color.outline),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(ctrl.recentlySearchedkeywords.value[i]),
                              const SizedBox(
                                width: 16,
                              ),
                              GestureDetector(
                                onTap: () {
                                  ctrl.onRemoveKeyword(
                                      ctrl.recentlySearchedkeywords.value[i]);
                                },
                                child: Icon(
                                  Icons.clear,
                                  color: context.color.onBackground,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                  ],
                ),
              ),
            ],
          ),
        );
      });

  Widget get _recommendedTags => Observer(builder: (context) {
        final ctrl = controller(context);
        return ctrl.isLoadingTags
            ? Padding(
                padding: const EdgeInsets.all(50),
                child: Center(
                  child: LoadingAnimationWidget.prograssiveDots(
                      color: context.color.primary, size: 50),
                ),
              )
            : Visibility(
                visible: ctrl.tags.isNotEmpty,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _label('popular_tags'),
                    Wrap(
                      spacing: 10,
                      children: [
                        for (int i = 0; i < ctrl.tags.length; i++)
                          _buildTagItem(ctrl.tags.elementAt(i).name, i)
                      ],
                    )
                  ],
                ),
              );
      });

  Widget _buildTagItem(String tag, int index) {
    return Builder(builder: (context) {
      return SButton(
        style: SButtonStyle.text,
        onPressed: () {
          controller(context).onTapKeyword('#$tag');
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 36),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors
                .primaries[(index + tag.length) % Colors.primaries.length]
                .withOpacity(0.7),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '#$tag',
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    });
  }
}
