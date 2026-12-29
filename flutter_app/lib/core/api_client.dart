import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiClient {
  static const String baseUrl = "https://b2ktour.top/api";
  static int? userId;

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getInt('user_id');
  }

  static Future<void> saveUser(int id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('user_id', id);
    userId = id;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_id');
    userId = null;
  }

  static Future<Map<String, dynamic>> get(String path) async {
    final res = await http.get(Uri.parse("$baseUrl/$path"));
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> post(String path, Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse("$baseUrl/$path"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );
    return jsonDecode(res.body);
  }
}