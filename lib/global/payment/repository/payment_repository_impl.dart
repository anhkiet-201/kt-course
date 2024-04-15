import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/services/model/pay_intent/pay_intent.dart';
import 'package:kt_course/core/services/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/core/services/model/user_subscription/user_subscription.dart';
import 'package:kt_course/global/auth/auth_repository_provider.dart';
import 'package:kt_course/global/payment/repository/payment_repository.dart';
import 'package:uuid/uuid.dart';

class PaymentRepositoryImpl
    with AuthRepositoryProvider, FirebaseFireStoreProvider
    implements PaymentRepository {
  final stripe = Stripe.instance;

  @override
  Future<bool> subscribe({required SubscriptionPlans plans}) async {
    final user = authRepository.user;
    if (user == null) return false;
    try {
      final PayIntent payIntent = await fireStore.createPayIntent(
        plans: plans,
        user: user,
      );
      final expiredDate = DateTime.now()
          .add(Duration(days: plans.type.day * plans.availabilityTime))
          .millisecondsSinceEpoch;
      final UserSubscription userSubscription = UserSubscription(
        id: const Uuid().v8(),
        paymentIntentClientSecret: payIntent.clientSecret,
        plans: plans,
        expiredDate: expiredDate,
        paidDate: payIntent.created,
      );
      fireStore.addSubscription(subscription: userSubscription, user: user);
      final gpay = PaymentSheetGooglePay(
        amount: '${plans.price}',
        merchantCountryCode: plans.currency,

        /// TODO: Set testEnv is `false` if in relase mode
        testEnv: true,
      );

      /// Init Stripe payment sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: payIntent.clientSecret,
          merchantDisplayName: plans.name,
          googlePay: gpay,
          customerId: user.stripeId,
        ),
      );

      /// Show payment sheet
      await stripe.presentPaymentSheet();
    } catch (error) {
      log.e(error);
      fireStore.removeSubscription(user: user);
      rethrow;
    }
    return true;
  }

  @override
  Future<bool> checkRecentSubscriptionPlans() async {
    final user = authRepository.user;
    if (user?.subscription == null) return false;
    try {
      final PayIntent payIntent = await fireStore.getPayIntentBySecrect(
          secret: user!.subscription!.paymentIntentClientSecret);
      if (payIntent.status != PayStatus.succeeded) {
        return false;
      }
      return true;
    } catch (error) {
      log.e(error);
      return false;
    }
  }

  @override
  Future<void> syncSubscriptionPlans({PaidStatus? withStatus}) async {
    final user = authRepository.user;
    if (user == null) return;
    try {
      if (withStatus != null && user.subscription != null) {
        if (withStatus == PaidStatus.paid) {
          await fireStore.addSubscription(
              subscription: user.subscription!.copyWith(
                paidStatus: withStatus,
              ),
              user: user);
        } else {
          await fireStore.removeSubscription(user: user);
        }
        return;
      }
      final isRecentPaid = await checkRecentSubscriptionPlans();
      if (isRecentPaid && user.subscription != null) {
        await fireStore.addSubscription(
            subscription: user.subscription!.copyWith(
              paidStatus: PaidStatus.paid,
            ),
            user: user);
      } else {
        await fireStore.removeSubscription(user: user);
      }
    } catch (error) {
      log.e(error);
      rethrow;
    }
  }
}
