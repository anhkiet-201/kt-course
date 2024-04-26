import 'package:kt_course/core/di/injector.dart';
import 'package:kt_course/global/payment/repository/payment_repository.dart';

mixin PaymentRepositoryProvider {
  PaymentRepository get paymentRepository => injector.get<PaymentRepository>();
}