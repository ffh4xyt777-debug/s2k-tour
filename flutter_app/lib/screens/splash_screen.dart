import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/api_client.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateNext();
  }

  Future<void> _navigateNext() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    if (!mounted) return;

    if (AppTheme.maintenanceMode) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("App is under maintenance mode.")),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.splashBg,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.card,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.splashText.withOpacity(0.45),
                      blurRadius: 45,
                      spreadRadius: 8,
                    ),
                  ],
                  image: const DecorationImage(
                    image: AssetImage(AppTheme.logoAsset),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                AppTheme.appName,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.splashText,
                  letterSpacing: 2.5,
                ),
              ),
              const SizedBox(height: 12),
              const Text("Loading app data...", style: TextStyle(color: Colors.white54, fontSize: 14)),
              const SizedBox(height: 35),
              SizedBox(
                width: 44,
                height: 44,
                child: CircularProgressIndicator(color: AppTheme.splashText, strokeWidth: 3.5),
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Text("VERSION 1.8.0", style: TextStyle(color: Colors.white24, fontSize: 12, letterSpacing: 1.5)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}