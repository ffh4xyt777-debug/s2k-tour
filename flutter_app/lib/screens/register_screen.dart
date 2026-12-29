import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/api_client.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final userCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();
  bool agree = false;
  bool busy = false;

  Future<void> _register() async {
    if (!agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please agree to Rules & Policy")),
      );
      return;
    }
    if (passCtrl.text != confirmCtrl.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    setState(() => busy = true);
    try {
      final res = await ApiClient.post("auth.php?action=register", {
        "username": userCtrl.text.trim(),
        "email": emailCtrl.text.trim(),
        "phone": "+88${phoneCtrl.text.trim()}",
        "password": passCtrl.text,
      });

      if (res['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Registration successful! Please login.")),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(res['message'] ?? "Error")),
        );
      }
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Server connection error")),
      );
    }
    setState(() => busy = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text("Create an account",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppTheme.primary)),
              const Text("Start your journey with us", style: TextStyle(color: Colors.white54)),
              const SizedBox(height: 24),

              _field("Username", "Enter your username", Icons.person, userCtrl),
              const SizedBox(height: 12),
              _field("Email", "Enter your email", Icons.email, emailCtrl),
              const SizedBox(height: 12),
              _field("Phone Number (+88)", "Enter 11-digit number", Icons.phone, phoneCtrl, keyboard: TextInputType.phone),
              const SizedBox(height: 12),
              _field("Password", "Enter your password", Icons.lock, passCtrl, obscure: true),
              const SizedBox(height: 12),
              _field("Confirm Password", "Confirm your password", Icons.lock, confirmCtrl, obscure: true),
              const SizedBox(height: 16),

              Row(
                children: [
                  Checkbox(
                    value: agree,
                    activeColor: AppTheme.primary,
                    onChanged: (v) => setState(() => agree = v ?? false),
                  ),
                  const Expanded(
                    child: Text("I agree to all Rules, Regulations and Policy", style: TextStyle(fontSize: 13)),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: busy ? null : _register,
                  child: busy
                      ? const CircularProgressIndicator(color: Colors.black)
                      : const Text("Register"),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account? ", style: TextStyle(color: Colors.white54)),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text("Sign In", style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String label, String hint, IconData icon, TextEditingController ctrl,
      {bool obscure = false, TextInputType keyboard = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.white70)),
        const SizedBox(height: 6),
        TextField(
          controller: ctrl,
          obscureText: obscure,
          keyboardType: keyboard,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: AppTheme.primary),
            filled: true,
            fillColor: AppTheme.card,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }
}