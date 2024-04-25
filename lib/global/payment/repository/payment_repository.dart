import 'package:kt_course/core/base/repository/base_repository.dart';
import 'package:kt_course/core/services/model/pay_intent/pay_intent.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';

abstract interface class PaymentRepository extends BaseRepository {
  Future<PayIntent?> subscribe({required SubscriptionPlans plans});

  Future<PayStatus> getPayIntentStatus();
}