import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  AppConfig._();
  static final firebaseApiKeyAndroid = dotenv.get('FIREBASE_API_KEY_ANDROID');
  static final firebaseApiKeyIos = dotenv.get('FIREBASE_API_KEY_IOS');
  static final firebaseAppId = dotenv.get('FIREBASE_APP_ID');
  static final firebaseMessagingSenderId = dotenv.get('FIREBASE_MESSAGING_SENDER_ID');
  static final firebaseProjectId = dotenv.get('FIREBASE_PROJECT_ID');
  static final firebaseStorageBucket = dotenv.get('FIREBASE_STORAGE_BUCKET');
  static final sendbirdChatAppId = dotenv.get('SEND_BIRD_APP_ID');
  static final apiHost = dotenv.get('KT_COURSE_API_HOST');
  static final googleClientId = dotenv.get('GOOGLE_CLIENT_ID');
  static final stripeHost = dotenv.get('STRIPE_HOST');
  static final stripePublicKey = dotenv.get('STRIPE_PUBLIC_KEY');
  static final stripeSecretKey = dotenv.get('STRIPE_SECRET_KEY');
  static final bannerAdsCa = dotenv.get('BANNER_ADS_CA');
  static final rewardedAdsCa = dotenv.get('REWARDED_ADS_CA');
}
