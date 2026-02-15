import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Future<void> saveUser(Map<String, String> userData) async {
    final prefs = await SharedPreferences.getInstance();
    userData.forEach((key, value) {
      prefs.setString(key, value);
    });
    prefs.setBool('loggedIn', true);
  }

  static Future<Map<String, String>> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'rationCard': prefs.getString('rationCard') ?? '',
      'name': prefs.getString('name') ?? '',
      'mobile': prefs.getString('mobile') ?? '',
      'dob': prefs.getString('dob') ?? '',
    };
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
