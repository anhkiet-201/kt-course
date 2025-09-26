import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/number_extensions.dart';
import 'package:kt_course/core/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/ui/widgets/bouncing_tap_wrapper/bouncing_tap_wrapper.dart';
import 'package:kt_course/ui/widgets/placeholder/s_placeholder.dart';
import 'package:kt_course/ui/widgets/subscription_plans_list/controller/subscription_plans_list_controller.dart';

class SubscriptionPlansList extends StatelessWidget {
  SubscriptionPlansList({super.key});

  final ctrl = SubscriptionPlansListController();

  @override
  Widget build(BuildContext context) {
    return Observer(builder: (context) {
      return SingleChildScrollView(
        physics: ctrl.isLoading
            ? const NeverScrollableScrollPhysics()
            : const BouncingScrollPhysics(),
        child: ctrl.isLoading
            ? Column(
                children: [
                  SizedBox(
                    height: context.mediaQueryPadding.top,
                  ),
                  _subscriptionPlansCardPlaceholder,
                  _subscriptionPlansCardPlaceholder,
                  _subscriptionPlansCardPlaceholder
                ],
              )
            : Column(
                children: [
                  SizedBox(
                    height: context.mediaQueryPadding.top,
                  ),
                  for (var plan in ctrl.data) _subscriptionPlansCard(plan)
                ],
              ),
      );
    });
  }

  Widget get _subscriptionPlansCardPlaceholder => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SPlaceholder(
              height: context.width,
            ),
          ),
        );
      });

  Widget _subscriptionPlansCard(SubscriptionPlans plan) {
    return Builder(builder: (context) {
      return BouncingTapWaraper(
        child: GestureDetector(
          onTap: () {
            if(ctrl.paymentController.isHandling) return;
            ctrl.subscripe(plan);
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            decoration: BoxDecoration(
              color: Color.lerp(context.color.background, Colors.grey, 0.05),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: context.color.background,
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _priceSticker(plan),
                _premiumLogo(plan),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Divider(),
                ),
                _description(plan),
                _button(plan),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _button(SubscriptionPlans plan) => Builder(builder: (context) {
        final colorIndex = plan.name.length % (Colors.accents.length - 1);
        return Container(
          margin: const EdgeInsets.all(16),
          height: 50,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Color.lerp(
                Colors.primaries[colorIndex],
                Colors.white,
                0.5,
              ),
              borderRadius: BorderRadius.circular(25)),
          child: Text(
            'buy_premium'.tr(args: [(plan.name)]),
            style: context.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      });

  Widget _description(SubscriptionPlans plan) => Builder(builder: (context) {
        final list = plan.descriptions;
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: list.map((e) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 4, right: 5),
                      child: Icon(
                        Icons.circle,
                        color: context.color.onBackground,
                        size: 8,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        e,
                        style: context.textTheme.labelMedium,
                      ),
                    )
                  ],
                ),
              );
            }).toList(),
          ),
        );
      });

  Widget _premiumLogo(SubscriptionPlans plan) => Builder(builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Premium ${plan.name}',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      });

  Widget _priceSticker(SubscriptionPlans plan) => Builder(builder: (context) {
        final colorIndex = plan.name.length % (Colors.accents.length - 1);
        return DecoratedBox(
          decoration: BoxDecoration(
            color: Color.lerp(
              Colors.primaries[colorIndex],
              Colors.white,
              0.5,
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 32,
            ),
            child: Text(
              'premium_short_des'.tr(
                context: context,
                args: [
                  plan.price.pricesFormat,
                  '${plan.availabilityTime}',
                  plan.type.label.tr(context: context),
                ]
              ),
              style: context.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      });
}
