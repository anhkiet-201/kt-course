import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class SBannerAd extends StatelessWidget {
  final BannerAd? ad;
  const SBannerAd(this.ad, {super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ad == null
          ? const SizedBox.shrink()
          : SizedBox(
              width: ad!.size.width.toDouble(),
              height: ad!.size.height.toDouble(),
              child: AdWidget(ad: ad!),
            ),
    );
  }
}
