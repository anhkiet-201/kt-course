// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/payment/payment_controller_provider.dart';
import 'package:mobx/mobx.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';
part 'subscription_plans_list_controller.g.dart';

class SubscriptionPlansListController = _SubscriptionPlansListControllerBase
    with _$SubscriptionPlansListController;

abstract class _SubscriptionPlansListControllerBase extends BaseController
    with Store, ApiRepositoryProvider, PaymentControllerProvider {
  @readonly
  bool _isLoading = false;

  @readonly
  List<SubscriptionPlans> _data = [];

  _SubscriptionPlansListControllerBase() {
    _initialize();
  }

  @action
  Future<void> _initialize() async {
    try {
      _isLoading = true;
      _data = await _loadData();
      _isLoading = false;
    } catch (error) {
      log.e(error);
      nav.showSnackBar(error: error);
    }
  }

  Future<List<SubscriptionPlans>> _loadData() =>
      apiRepository.getSubscriptionPlans();

  Future<void> subscripe(SubscriptionPlans plans) =>
      paymentController.subscribe(plans: plans);

  @override
  FutureOr onDispose() {}
}
