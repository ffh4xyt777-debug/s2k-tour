import 'package:flutter/material.dart';

class AppTheme {
  static const String appName = "CM FF CLUB";
  static const String logoAsset = "assets/cm_logo.png";

  static Color primary = const Color(0xFFFF7900);
  static Color secondary = const Color(0xFF000000);
  static Color bg = const Color(0xFF0B0B0B);
  static Color card = const Color(0xFF171717);
  static Color splashBg = const Color(0xFF0B0B0B);
  static Color splashText = const Color(0xFFFF7900);
  static bool maintenanceMode = false;

  static String welcomeTitle = "WELCOME NOTICE";
  static String welcomeText =
      "CM FF CLUB-এ সবাইকে স্বাগতম!\nআমাদের অ্যাপ প্রতিদিন সকাল 10:00 টা থেকে রাত 3:00 টা পর্যন্ত সক্রিয় থাকবে।\nপ্রতিদিনের সকল Withdraw রাত 2:00 টার মধ্যে সম্পন্ন করা হয়।\nখেলা শুরু করার আগে অবশ্যই \"All Rules\" ভালোভাবে পড়ে নিন।\nরুমে ঢোকার পর সরাসরি কোনো স্লটে বসবেন না, প্রথমে Observer অপশনে যান।";
  static String welcomeButton = "READ ALL TO CONTINUE";

  static Color parseHex(String? hex, Color fallback) {
    if (hex == null || hex.isEmpty) return fallback;
    try {
      hex = hex.replaceAll('#', '');
      if (hex.length == 6) hex = 'FF$hex';
      return Color(int.parse('0x$hex'));
    } catch (_) {
      return fallback;
    }
  }

  static void applySettings(Map<String, dynamic> s) {
    maintenanceMode = (s['maintenance_mode'] == 1);
    primary = parseHex(s['primary_color'], primary);
    bg = parseHex(s['bg_color'], bg);
    card = parseHex(s['card_color'], card);
    splashBg = parseHex(s['splash_bg_color'], splashBg);
    splashText = parseHex(s['splash_text_color'], splashText);
    secondary = parseHex(s['secondary_color'], secondary);
  }

  static void applyWelcome(Map<String, dynamic> w) {
    welcomeTitle = w['title'] ?? welcomeTitle;
    welcomeText = w['text'] ?? welcomeText;
    welcomeButton = w['button'] ?? welcomeButton;
  }

  static ThemeData build() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      primaryColor: primary,
      cardColor: card,
      fontFamily: 'Roboto',
      colorScheme: ColorScheme.dark(
        primary: primary,
        secondary: const Color(0xFFFF9A3D),
        surface: card,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}