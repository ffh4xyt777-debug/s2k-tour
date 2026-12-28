import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/api_client.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailCtrl = TextEditingController();
  final otpCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool otpSent = false;
  bool busy = false;

  Future<void> _sendOtp() async {
    setState(() => busy = true);
    try {
      final res = await ApiClient.post("auth.php?action=send_otp", {
        "email": emailCtrl.text.trim(),
      });
      if (res['status'] == 'success') {
        setState(() => otpSent = true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("OTP sent. Demo OTP: ${res['debug_otp'] ?? ''}")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? "Error")));
      }
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Server error")));
    }
    setState(() => busy = false);
  }

  Future<void> _reset() async {
    setState(() => busy = true);
    try {
      final res = await ApiClient.post("auth.php?action=reset_password", {
        "email": emailCtrl.text.trim(),
        "otp": otpCtrl.text.trim(),
        "new_password": passCtrl.text,
      });
      if (res['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Password updated")));
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? "Error")));
      }
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Server error")));
    }
    setState(() => busy = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Forgot Password")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: emailCtrl,
              enabled: !otpSent,
              decoration: InputDecoration(
                labelText: "Registered Email",
                filled: true,
                fillColor: AppTheme.card,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 16),
            if (otpSent) ...[
              TextField(
                controller: otpCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "OTP",
                  filled: true,
                  fillColor: AppTheme.card,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passCtrl,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "New Password",
                  filled: true,
                  fillColor: AppTheme.card,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 20),
            ],
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: busy ? null : (otpSent ? _reset : _sendOtp),
                child: busy
                    ? const CircularProgressIndicator(color: Colors.black)
                    : Text(otpSent ? "Reset Password" : "Send OTP"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
