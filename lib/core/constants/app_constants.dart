abstract final class AppConstants {
  static const String carTrawlerUrl =
      'https://partner-whitelabel.cartrawler.com/?client=741100&tv=66E839C8#/searchcars';

  static const Duration splashDuration = Duration(milliseconds: 2800);
  static const Duration animationFast = Duration(milliseconds: 300);
  static const Duration animationNormal = Duration(milliseconds: 500);
  static const Duration animationSlow = Duration(milliseconds: 800);
  static const Duration animationVerySlow = Duration(milliseconds: 1200);

  static const String appName = 'Car Rentals App';
  static const String appTagline = 'Find. Book. Drive.';

  // Bundle Identifiers
  static const String androidPackageName = 'com.crayon.car_rental_app';
  static const String iosBundleId = 'com.Crayon.Car-Rental-App';

  // Store URLs for Sharing & Rating
  static const String iosAppId = '1198995995';
  static const String playStoreUrl = 'https://play.google.com/store/apps/details?id=$androidPackageName';
  static const String appStoreUrl = 'https://apps.apple.com/app/id$iosAppId';
  static const String appStoreReviewUrl = 'https://apps.apple.com/app/id$iosAppId?action=write-review';
}
