import 'package:kt_course/core/di/injector.dart';
import 'package:kt_course/global/payment/controller/payment_controller.dart';

mixin PaymentControllerProvider {
  PaymentController get paymentController => injector.get<PaymentController>();
}