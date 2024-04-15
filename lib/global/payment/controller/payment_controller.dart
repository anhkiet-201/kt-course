import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/core/services/model/user_subscription/user_subscription.dart';
import 'package:kt_course/global/payment/payment_repository_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'payment_controller.g.dart';

class PaymentController = _PaymentControllerBase with _$PaymentController;

abstract class _PaymentControllerBase extends BaseController with Store, PaymentRepositoryProvider {

  @readonly
  bool _isHandling = false;

  @action
  Future<void> subscribe({required SubscriptionPlans plans}) async {
    _isHandling = true;
    try {
      await paymentRepository.subscribe(plans: plans);
      await paymentRepository.syncSubscriptionPlans(withStatus: PaidStatus.paid);
    } catch(error) {
      nav.showSnackBar(error: error);
    } finally {
      _isHandling = false;
    }
  }

  Future<void> syncSubscriptionPlans() => paymentRepository.syncSubscriptionPlans();

  @override
  FutureOr onDispose() {

  }
}