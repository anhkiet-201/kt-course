import 'package:easy_localization/easy_localization.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:kt_course/common/extensions/hero_animation_extensions.dart';
import 'package:kt_course/core/navigation/navigator.dart' as navigator;
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/global/api/api_controller_provider.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/mobile_ads/ads_type/ads_type.dart';
import 'package:kt_course/global/player/player_controller_provider.dart';
import 'package:kt_course/ui/pages/discover/controller/discover_controller.dart';
import 'package:kt_course/ui/widgets/ads/s_ads.dart';
import 'package:kt_course/ui/widgets/avatar/avatar.dart';
import 'package:kt_course/ui/widgets/bouncing_tap_wrapper/bouncing_tap_wrapper.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/card/listened_recently.dart';
import 'package:kt_course/ui/widgets/common/bottom_spacing.dart';
import 'package:kt_course/ui/widgets/discover_recommended_section/controller/discover_section_controller.dart';
import 'package:kt_course/ui/widgets/discover_recommended_section/discover_recommended_section.dart';
import 'package:kt_course/ui/widgets/staggered_list/staggered_list.dart';

class DiscoverPage extends StatelessWidget
    with
        ControllerProvider<DiscoverController>,
        PlayerControllerProvider,
        ApiControllerProvider,
        AuthControllerProvider {
  const DiscoverPage({super.key});

  static final maxPageHeight =
      (navigator.Navigator.globalContext?.height ?? 100) * 0.8;
  static final pageSnapPoint = maxPageHeight * 0.2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
            // padding: EdgeInsets.only(top: context.mediaQueryViewPadding.top),
            children: [
              _topBar,
              Expanded(
                child: Observer(builder: (context) {
                  return SingleChildScrollView(
                    // physics: ScrollSnappingPhysics(),
                    child: Column(
                      children: [
                        _topAds,
                        DiscoverRecommendedSection(
                          discoverSectionType:
                              DiscoverSectionType.hotWithin7Days,
                        ),
                        DiscoverRecommendedSection(
                          discoverSectionType:
                              DiscoverSectionType.addedPlaylistmost,
                        ),
                        const BottomSpacing(),
                      ],
                    ),
                  );
                }),
              ),
            ]),
      ),
    );
  }

  Widget get _topBar => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(
            height: 50,
            child: Align(
              alignment: Alignment.center,
              child: Row(
                children: [
                  SButton(
                    style: SButtonStyle.wrapItem,
                    expand: false,
                    onPressed: controller(context).showAccountSheet,
                    child: const Avatar(
                      size: 46,
                    ).heroTag('avatar'),
                  ),
                  const SizedBox(
                    width: 4,
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          ...TopbarOption.values.map((item) {
                            return _buildTopbarButton(item);
                          }),
                        ],
                      ),
                    ),
                  ),
                  _notifications,
                ],
              ),
            ),
          ),
        );
      });

  Widget get _notifications => Observer(builder: (context) {
        return SButton(
          style: SButtonStyle.text,
          expand: false,
          onPressed: nav.toNotifications,
          child: Badge(
            isLabelVisible: apiController.totalNewNotifications > 0,
            label: Text('${apiController.totalNewNotifications}'),
            child: Icon(
              Icons.notifications,
              color: context.color.onBackground,
              size: 24,
            ),
          ),
        );
      });

  Widget _buildTopbarButton(TopbarOption option) => Builder(builder: (context) {
        final ctr = controller(context);
        return BouncingTapWaraper(
          child: GestureDetector(
            onTap: () {
              ctr.selectOption(option);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                  color: ctr.selectedOption == option
                      ? context.color.primary
                      : null,
                  borderRadius: BorderRadius.circular(25),
                  border: ctr.selectedOption != option
                      ? Border.all(
                          color: context.color.outline.withOpacity(0.5),
                          width: 2,
                        )
                      : null),
              child: Text(
                option.title.tr(),
                style: context.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ctr.selectedOption == option
                      ? context.color.background
                      : context.color.onBackground,
                ),
              ),
            ),
          ),
        );
      });

  Widget get _topAds => Observer(
        builder: (BuildContext context) {
          return !authController.isPremium
              ? SAds(
                  BannerType.adaptive(
                    size: AdSize(
                      width: context.width.toInt(),
                      height: 250,
                    ),
                  ),
                )
              : const SizedBox.shrink();
        },
      );

  Widget get _listenedRecentlyList => Builder(builder: (context) {
        final list = [
          'SG - DJ Snake, Ozuna, Megan Thee Stallion, LISA of BLACKPINK',
          'Love Letter ',
          'Original Sin - Sofi Tukker, Felix Jaehn ',
          'Peru - Fireboy DML',
          // 'No Choice - Tame Impala',
          // 'When you feel like this - Hermitude ft. The Jungle Giants',
          // 'jealousy - FKA twigs ft. Rema',
          // 'Sweetest Pie - Megan The Stallion, Dua Lipa',
        ];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: StaggeredList(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            length: list.length,
            builder: (index) => ListenedRecentlyCard(title: list[index]),
          ),
        );
      });

  // Widget _recommendedSection() {
  //   return Builder(builder: (context) {
  //     return Padding(
  //       padding: const EdgeInsets.symmetric(vertical: 16),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Padding(
  //             padding: const EdgeInsets.symmetric(horizontal: 16),
  //             child: Text(
  //               'Tuyển tập hàng đầu của bạn',
  //               style: context.textTheme.titleLarge
  //                   ?.copyWith(fontWeight: FontWeight.bold),
  //             ),
  //           ),
  //           const SizedBox(
  //             height: 16,
  //           ),
  //           SingleChildScrollView(
  //             padding: const EdgeInsets.symmetric(horizontal: 16),
  //             scrollDirection: Axis.horizontal,
  //             child: Row(
  //               children: [
  //                 for (int i = 0; i < 10; i++)
  //                   Padding(
  //                     padding: EdgeInsets.only(right: i < 9 ? 8 : 0),
  //                     child: PlayListCard(),
  //                   )
  //               ],
  //             ),
  //           ),
  //         ],
  //       ),
  //     );
  //   });
  // }

  Widget get _recommendedCard => Observer(builder: (context) {
        return SizedBox(
          height: DiscoverPage.maxPageHeight,
          child: PageView(
            children: [
              for (int i = 0; i < 10; i++)
                Container(
                  color: Colors.primaries[i],
                  alignment: Alignment.topCenter,
                  child: const Text('da'),
                )
            ],
          ),
        );
      });

  ///

  Widget get _horizontalList => Builder(builder: (context) {
        return SingleChildScrollView(
          padding: const EdgeInsets.only(left: 20),
          scrollDirection: Axis.horizontal,
          child: Row(children: [
            for (int i = 0; i < 10; i++)
              Padding(
                padding: EdgeInsets.only(right: 20),
                child: GestureDetector(
                  onTap: () => nav.toMusicPlayer(),
                  child: ListenedRecentlyCard(
                    title: '',
                  ),
                ),
              )
          ]),
        );
      });

  Widget get _categories => Builder(builder: (context) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [for (int i = 0; i < 10; i++) _categoryItem],
          ),
        );
      });

  Widget get _categoryItem => Builder(builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
              color: context.color.background.withOpacity(0.5),
              borderRadius: BorderRadius.circular(20)),
          alignment: Alignment.center,
          child: const Text(
            'Category',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        );
      });
}
