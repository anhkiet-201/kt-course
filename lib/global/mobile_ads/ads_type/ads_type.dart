import 'package:google_mobile_ads/google_mobile_ads.dart';

// Abstract interface class to define an AdsType
abstract class AdsType<T> {}

// Concrete class representing a Banner Ad type
class BannerType extends AdsType<BannerAd> {
  // Optional AdSize property to specify the size of the banner
  final AdSize? size;

  // Private constructor to enforce using factory methods
  BannerType._(this.size);

  // Factory methods to create BannerType objects with predefined sizes
  factory BannerType.standard() => BannerType._(
      const AdSize(width: 320, height: 50)); // Standard banner size (320x50)
  factory BannerType.large() => BannerType._(
      const AdSize(width: 320, height: 100)); // Large banner size (320x100)
  factory BannerType.medium() => BannerType._(
      const AdSize(width: 320, height: 250)); // Medium banner size (320x250)
  factory BannerType.fullSize() => BannerType._(
      const AdSize(width: 468, height: 60)); // Full-size banner size (468x60)
  factory BannerType.leaderboard() => BannerType._(
      const AdSize(width: 728, height: 90)); // Leaderboard banner size (728x90)
  factory BannerType.adaptive({AdSize? size}) =>
      BannerType._(size); // Adaptive banner with optional size
}

class RewardedType extends AdsType<RewardedAd> {}
