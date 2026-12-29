import 'package:flutter/material.dart';
import '../core/theme.dart';

class WelcomeNotice extends StatelessWidget {
  const WelcomeNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppTheme.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: AppTheme.primary.withOpacity(0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.bg,
                boxShadow: [
                  BoxShadow(color: AppTheme.primary.withOpacity(0.4), blurRadius: 25),
                ],
                image: const DecorationImage(
                  image: AssetImage(AppTheme.logoAsset),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              AppTheme.welcomeTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(
              AppTheme.welcomeText,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Colors.white70, height: 1.5),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(AppTheme.welcomeButton),
              ),
            ),
          ],
        ),
      ),
    );
  }
}