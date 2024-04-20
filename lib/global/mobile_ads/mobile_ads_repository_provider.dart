import 'package:kt_course/core/di/Injector.dart';
import 'package:kt_course/global/mobile_ads/repository/mobile_ads_repository.dart';

mixin MobileAdsRepositoryProvider {
  MobileAdsRepository get mobile_adsRepository => injector.get<MobileAdsRepository>();
}