// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/payment/payment_repository_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'payment_controller.g.dart';

class PaymentController = _PaymentControllerBase with _$PaymentController;

abstract class _PaymentControllerBase extends BaseController
    with Store, PaymentRepositoryProvider, AuthControllerProvider {
  @readonly
  bool _isHandling = false;

  @action
  Future<void> subscribe({required SubscriptionPlans plans}) async {
    _isHandling = true;
    try {
      final payIntent = await paymentRepository.subscribe(plans: plans);
      if (payIntent == null) {
        throw 'Error while create payment';
      }
    } catch (error) {
      nav.showSnackBar(error: error);
    } finally {
      _isHandling = false;
    }
  }

  @override
  FutureOr onDispose() {}
}
