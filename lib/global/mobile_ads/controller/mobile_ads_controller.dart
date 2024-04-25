import 'dart:async';

import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:kt_course/app/navigation/navigator_impl.dart';
import 'package:kt_course/common/app_config.dart';
import 'package:kt_course/core/logger/logger.dart';
import 'package:kt_course/global/mobile_ads/ads_type/ads_type.dart';
import 'package:kt_course/core/base/controller/base_controller.dart';

class MobileAdsController extends BaseController {
  MobileAdsController._();

  static final instance = MobileAdsController._();

  Future<T?> loadAd<T extends Ad>({required AdsType<T> type}) async {
    return switch (type) {
      BannerType bannerType => await _buildBannerAd<T>(bannerType),
      _ => null
    };
  }

  Future<T?> _buildBannerAd<T>(BannerType type) async {
    // Get an BannerAdSize before loading the ad.
    var size = type.size ??
        await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
            globalContext?.size?.width.truncate() ?? 0);
    if (size == null) {
      log.e('Load ad error',
          message: 'Unable to get height of anchored banner.');
      return null;
    }
    BannerAd? bannerAd = BannerAd(
        size: size,
        adUnitId: AppConfig.bannerAdsCa,
        listener: BannerAdListener(onAdLoaded: (ad) {
          log.i('Ad was loaded.');
        }, onAdFailedToLoad: (ad, error) {
          log.e('Load ad error', message: 'BannerAd failed to load: $error');
          ad.dispose();
        }),
        request: const AdRequest());
    await bannerAd.load();
    return bannerAd as T;
  }

  @override
  FutureOr onDispose() {}
}
