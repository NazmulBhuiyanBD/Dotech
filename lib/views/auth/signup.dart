import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:testproject/controllers/authcontroller.dart';

class SignupScreen extends StatelessWidget {
  final TextEditingController userCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final AuthController auth = Get.find();

  SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1424),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Create Account", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Join our marketplace today", style: TextStyle(color: Colors.white54, fontSize: 14)),
            const SizedBox(height: 40),
            _field(userCtrl, Icons.person_add_alt, "Enter Username"),
            const SizedBox(height: 15),
            _field(passCtrl, Icons.vpn_key_outlined, "Enter Password", isPass: true),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF004AAD), // Blue button for signup
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () => auth.signup(userCtrl.text, passCtrl.text),
                child: const Text("Sign Up", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: () => Get.back(),
                child: const Text("Already have an account? Sign In", style: TextStyle(color: Colors.white54)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController ctrl, IconData icon, String hint, {bool isPass = false}) {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF1A2235), borderRadius: BorderRadius.circular(10)),
      child: TextField(
        controller: ctrl,
        obscureText: isPass,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white70),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white24),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}