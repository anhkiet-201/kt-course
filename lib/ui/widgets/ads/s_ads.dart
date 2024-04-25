import 'package:flutter/widgets.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:kt_course/global/auth/auth_controller_provider.dart';
import 'package:kt_course/global/mobile_ads/ads_type/ads_type.dart';
import 'package:kt_course/global/mobile_ads/controller/mobile_ads_controller.dart';
import 'package:kt_course/ui/widgets/ads/s_banner_ad.dart';

class SAds<T extends Ad> extends StatefulWidget {
  final AdsType<T> type;
  const SAds(this.type, {super.key});

  @override
  State<SAds> createState() => _SAdsState();
}

class _SAdsState extends State<SAds> with AuthControllerProvider {
  final MobileAdsController _adsController = MobileAdsController.instance;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _adsController.loadAd(type: widget.type),
      builder: (_, snapshot) {
        final ad = snapshot.data;
        return switch (widget.type) {
          BannerType _ => SBannerAd(ad as BannerAd?),
          _ => const SizedBox.shrink()
        };
      },
    );
  }
}
