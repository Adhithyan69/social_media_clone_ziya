import 'package:shared_preferences/shared_preferences.dart';
import 'package:sm_clone_ziya/constants/text_constants.dart';

class SessionService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveLogin(String userId) async {
    await _prefs?.setBool(TextConstants.keyLoggedIn, true);
    await _prefs?.setString(TextConstants.keyUserId, userId);
  }

  static bool get isLoggedIn =>
      _prefs?.getBool(TextConstants.keyLoggedIn) ?? false;

  static String? get userId => _prefs?.getString(TextConstants.keyUserId);

  static Future<void> clear() async {
    await _prefs?.remove(TextConstants.keyLoggedIn);
    await _prefs?.remove(TextConstants.keyUserId);
  }
}
