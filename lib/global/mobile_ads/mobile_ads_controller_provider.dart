import 'package:kt_course/core/di/Injector.dart';
import 'package:kt_course/global/mobile_ads/controller/mobile_ads_controller.dart';

mixin MobileAdsControllerProvider {
  MobileAdsController get mobile_adsController => injector.get<MobileAdsController>();
}