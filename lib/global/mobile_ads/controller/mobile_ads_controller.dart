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
      RewardedType _ => await _buildRewardedAd<T>(),
      _ => null
    };
  }

  Future<T?> _buildRewardedAd<T>() async {
    RewardedAd? rewardedAd;
    await RewardedAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/5224354917',
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (RewardedAd ad) {
          ad.fullScreenContentCallback = FullScreenContentCallback(
            // Called when the ad showed the full screen content.
            onAdShowedFullScreenContent: (ad) {
              log.i('Ad is showing.');
            },
            // Called when an impression occurs on the ad.
            onAdImpression: (ad) {
              log.i('An impression occurs on the ad.');
            },
            // Called when the ad failed to show full screen content.
            onAdFailedToShowFullScreenContent: (ad, err) {
              // Dispose the ad here to free resources.
              log.e(err, message: 'Ad Failed To Show');
              ad.dispose();
            },
            // Called when the ad dismissed full screen content.
            onAdDismissedFullScreenContent: (ad) {
              // Dispose the ad here to free resources.
              log.i('Ad was Dismissed');
              ad.dispose();
            },
            // Called when a click is recorded for an ad.
            onAdClicked: (ad) {},
          );
          log.i('Ad was loaded.');
          rewardedAd = ad;
          ad.show(onUserEarnedReward: (ad, reward) {});
        },
        onAdFailedToLoad: (LoadAdError error) {
          log.e('Load ad error', message: 'RewardedAd failed to load: $error');
        },
      ),
    );
    await Future.doWhile(() => rewardedAd == null);
    return rewardedAd as T;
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
