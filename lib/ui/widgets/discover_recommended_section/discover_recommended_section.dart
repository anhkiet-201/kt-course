import 'package:flutter/widgets.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/firebase/fire_store/fire_store_query.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/card/play_list_card.dart';
import 'package:kt_course/ui/widgets/discover_recommended_section/controller/discover_recommended_section_controller.dart';
import 'package:kt_course/ui/widgets/placeholder/s_placeholder.dart';

class DiscoverRecommendedSection extends StatelessWidget {
  DiscoverRecommendedSection({
    super.key,
    required this.condition,
  });

  final SongCondition condition;
  late final DiscoverRecommendedSectionController controller =
      DiscoverRecommendedSectionController(condition);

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
                    : Text(
                        condition.label,
                        style: context.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      );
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
                                  controller.data[i].song,
                                ),
                              ),
                      )
                  ],
                ),
              );
            }),
          ],
        ),
      );
    });
  }

  Widget get _cardLoading => SPlaceholder(
        width: 170,
        height: 170,
        borderRadius: BorderRadius.circular(5),
      );
}
