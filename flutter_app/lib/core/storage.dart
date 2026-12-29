import 'package:shared_preferences/shared_preferences.dart';
class AppStorage {
  static const _tokenKey='auth_token';
  static Future<String?> token() async => (await SharedPreferences.getInstance()).getString(_tokenKey);
  static Future<void> saveToken(String token) async => (await SharedPreferences.getInstance()).setString(_tokenKey,token);
  static Future<void> clear() async => (await SharedPreferences.getInstance()).remove(_tokenKey);
}
