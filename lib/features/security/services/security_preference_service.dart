import 'package:shared_preferences/shared_preferences.dart';

class SecurityPreferenceService {
  static const _key = 'biometric_enabled';

  static Future<void> setBiometricAuthentication(bool isEnabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, isEnabled);
  }

  static Future<bool> isBiometricAuthenticationEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }
}
