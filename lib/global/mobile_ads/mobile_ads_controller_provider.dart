// ignore_for_file: non_constant_identifier_names

import 'package:kt_course/core/di/injector.dart';
import 'package:kt_course/global/mobile_ads/controller/mobile_ads_controller.dart';

mixin MobileAdsControllerProvider {
  MobileAdsController get mobile_adsController => injector.get<MobileAdsController>();
}