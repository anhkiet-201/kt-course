import 'package:flutter/foundation.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:kt_course/core/base/exception/api_error.dart';
import 'package:kt_course/core/firebase/firebase_provider.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/core/model/pay_intent/pay_intent.dart';
import 'package:kt_course/core/model/subscription_plans/subscription_plans.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/auth/auth_repository_provider.dart';
import 'package:kt_course/global/payment/repository/payment_repository.dart';

class PaymentRepositoryImpl
    with AuthRepositoryProvider, ApiRepositoryProvider, FirebaseFireStoreProvider
    implements PaymentRepository {
  final stripe = Stripe.instance;

  @override
  Future<PayIntent?> subscribe({required SubscriptionPlans plans}) async {
    final user = authRepository.user;
    if (user == null) return null;
    try {
      final PayIntent payIntent = await apiRepository.createPayIntent(
        plans: plans,
      );

      final gpay = PaymentSheetGooglePay(
        amount: '${plans.price}',
        merchantCountryCode: plans.currency,

        /// TODO: Set testEnv is `false` if in relase mode
        testEnv: kDebugMode,
      );

      /// Init Stripe payment sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
            paymentIntentClientSecret: payIntent.clientSecret,
            merchantDisplayName: plans.name,
            googlePay: gpay,
            customerId: user.stripeId,
            billingDetails: BillingDetails(
              name: user.name,
              email: user.email,
            )),
      );

      /// Show payment sheet
      await stripe.presentPaymentSheet();
      return payIntent;
    } catch (error) {
      log.e(error);
      apiRepository.removeSubscription(user: user);
      if (error is StripeException) {
        throw APIError(
            messages: [error.error.localizedMessage ?? 'Error from payment!']);
      }
      rethrow;
    }
  }

  @override
  Future<PayStatus> getPayIntentStatus() async {
    final user = authRepository.user;
    if (user?.subscription == null) return PayStatus.canceled;
    try {
      final PayIntent? payIntent = await fireStore.getPayIntentBySecrect(
          id: user!.subscription!.paymentIntentId, user: user);
      return payIntent?.status ?? PayStatus.canceled;
    } catch (error) {
      log.e(error);
      return PayStatus.canceled;
    }
  }
}