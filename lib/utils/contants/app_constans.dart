import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  static const String appName = 'Alison Ecommerce';
  static const String appVersion = '1.0.0';
  static String apiBaseUrl = dotenv.env['BASE_URL'] ?? '';
  static String imageBaseUrl = dotenv.env['IMG_BASE_URL'] ?? '';

}
