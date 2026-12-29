import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'core/api_client.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ApiClient.init();
  runApp(const CmFfClubApp());
}

class CmFfClubApp extends StatefulWidget {
  const CmFfClubApp({super.key});

  @override
  State<CmFfClubApp> createState() => _CmFfClubAppState();
}

class _CmFfClubAppState extends State<CmFfClubApp> {
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final res = await ApiClient.get("settings.php");
      if (res['status'] == 'success' && res['data'] != null) {
        AppTheme.applySettings(res['data']);
      }
    } catch (_) {}
    if (mounted) setState(() => _loaded = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(backgroundColor: Color(0xFF0B0B0B)),
      );
    }
    return MaterialApp(
      title: AppTheme.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(),
      home: const SplashScreen(),
    );
  }
}