import 'package:kt_course/core/base/repository/base_repository.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/core/services/model/user_subscription/user_subscription.dart';

abstract interface class PaymentRepository extends BaseRepository {
  Future<bool> subscribe({required SubscriptionPlans plans});

  Future<bool> checkRecentSubscriptionPlans();

  Future<void> syncSubscriptionPlans({PaidStatus? withStatus});
}