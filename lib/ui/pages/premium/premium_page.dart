import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/number_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/core/services/model/user_subscription/user_subscription.dart';
import 'package:kt_course/gen/assets.gen.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/pages/premium/controller/premium_controller.dart';
import 'package:kt_course/ui/widgets/bouncing_tap_wrapper/bouncing_tap_wrapper.dart';
import 'package:kt_course/ui/widgets/subscription_plans_list/subscription_plans_list.dart';

class PremiumPage extends StatelessWidget
    with ControllerProvider<PremiumController>, AuthControllerProvider {
  const PremiumPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Observer(builder: (context) {
        return Stack(
          alignment: Alignment.topCenter,
          children: [
            _background,
            if (authController.user?.subscription?.paidStatus !=
                PaidStatus.paid)
              SubscriptionPlansList()
            else
              _premiumCard
          ],
        );
      }),
    );
  }

  Widget get _premiumCard => Builder(builder: (context) {
        final subPlan = authController.user!.subscription!;
        return SingleChildScrollView(
          padding: EdgeInsets.only(top: context.mediaQueryPadding.top + 20),
          child: BouncingTapWaraper(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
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
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: DecoratedBox(
                      decoration: BoxDecoration(color: context.color.primary),
                      child: const SizedBox.square(
                        dimension: 300,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  Text(
                    'Premium ${subPlan.plans.name}',
                    style: context.textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.color.onBackground,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'Buy from: ${subPlan.paidDate.toDateTimeFormat}',
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.color.onBackground,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'Available to: ${subPlan.expiredDate.toDateTimeFormat}',
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.color.onBackground,
                    ),
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  _description(subPlan.plans)
                ],
              ),
            ),
          ),
        );
      });

      Widget _description(SubscriptionPlans plan) => Builder(builder: (context) {
        final list = plan.descriptions;
        return Column(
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
        );
      });

  Widget get _background => Builder(builder: (context) {
        return DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.amber,
            image: DecorationImage(
              image: Assets.images.background.provider(),
              fit: BoxFit.cover,
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black38,
                  Colors.black54,
                  context.color.background,
                ],
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 5,
                sigmaY: 5,
              ),
              child: SizedBox(
                width: context.width,
                height: context.width * 1.2,
              ),
            ),
          ),
        );
      });
}
