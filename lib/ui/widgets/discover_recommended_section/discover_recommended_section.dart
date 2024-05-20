import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/mobile_ads/ads_type/ads_type.dart';
import 'package:kt_course/ui/widgets/ads/s_ads.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/card/play_list_card.dart';
import 'package:kt_course/ui/widgets/discover_recommended_section/controller/discover_section_controller.dart';
import 'package:kt_course/ui/widgets/placeholder/s_placeholder.dart';

class DiscoverRecommendedSection extends StatelessWidget
    with AuthControllerProvider {
  DiscoverRecommendedSection({super.key, required this.discoverSectionType});

  final DiscoverSectionType discoverSectionType;

  late final DiscoverSectionController controller =
      DiscoverSectionController(discoverSectionType);

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Observer(builder: (context) {
                return controller.isLoading
                    ? SPlaceholder(
                        height: 25,
                        width: 100,
                        borderRadius: BorderRadius.circular(5),
                      )
                    : _title(discoverSectionType.title.tr(context: context));
              }),
            ),
            const SizedBox(
              height: 16,
            ),
            Observer(builder: (context) {
              final length = controller.isLoading ? 10 : controller.data.length;
              return SingleChildScrollView(
                physics: controller.isLoading
                    ? const NeverScrollableScrollPhysics()
                    : null,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (int i = 0; i < length; i++)
                      Padding(
                        padding: EdgeInsets.only(right: i < length - 1 ? 8 : 0),
                        child: controller.isLoading
                            ? _cardLoading
                            : SButton(
                                onPressed: () => controller.seeDetails(i),
                                style: SButtonStyle.wrapItem,
                                child: PlayListCard(
                                  controller.data[i],
                                  typeIndex: discoverSectionType.index,
                                ),
                              ),
                      )
                  ]..insert(
                      length ~/ 2 + 1,
                      _ads,
                    ),
                ),
              );
            }),
          ],
        ),
      );
    });
  }

  Widget get _ads => Observer(
        builder: (BuildContext context) {
          return !authController.isPremium
              ? SAds(
                  BannerType.adaptive(
                    size: const AdSize(
                      width: 170,
                      height: 170,
                    ),
                  ),
                )
              : const SizedBox.shrink();
        },
      );

  Widget get _cardLoading => SPlaceholder(
        width: 170,
        height: 170,
        borderRadius: BorderRadius.circular(5),
      );

  /// Mark the special text by %/text%
  Widget _title(String text) => Builder(builder: (context) {
        final buildText = text.split('%');
        return Text.rich(
          TextSpan(
              children: buildText
                  .map((e) => TextSpan(
                      text: e.replaceFirst('/', ''),
                      style: e.startsWith('/')
                          ? TextStyle(color: context.color.primary)
                          : null))
                  .toList()),
          style: context.textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        );
      });
}
