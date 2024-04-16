import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/core/base/controller/controller_provider.dart';
import 'package:kt_course/core/services/model/user_subscription/user_subscription.dart';
import 'package:kt_course/gen/assets.gen.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/ui/pages/premium/controller/premium_controller.dart';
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
              const Center(
                child: Text('You are premium!'),
              )
          ],
        );
      }),
    );
  }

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
