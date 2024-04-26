// ignore_for_file: non_constant_identifier_names

import 'package:kt_course/core/di/injector.dart';
import 'package:kt_course/global/mobile_ads/repository/mobile_ads_repository.dart';

mixin MobileAdsRepositoryProvider {
  MobileAdsRepository get mobile_adsRepository => injector.get<MobileAdsRepository>();
}