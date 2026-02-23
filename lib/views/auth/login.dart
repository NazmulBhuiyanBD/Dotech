import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:testproject/controllers/authcontroller.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController userCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final AuthController auth = Get.find();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1424), // Figma Navy
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("sign in", style: TextStyle(color: Colors.white70, fontSize: 20)),
            const SizedBox(height: 30),
            _customField(userCtrl, Icons.person_outline, "shl0145"),
            const SizedBox(height: 15),
            _customField(passCtrl, Icons.lock_outline, "Password", isPass: true),
            const SizedBox(height: 15),
            Row(
              children: [
                const Icon(Icons.check_box, color: Colors.blueAccent, size: 20),
                const SizedBox(width: 8),
                const Text("Remember username", style: TextStyle(color: Colors.white, fontSize: 13)),
                const Spacer(),
                Icon(Icons.help_outline, color: Colors.white.withOpacity(0.5)),
              ],
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () => auth.login(userCtrl.text, passCtrl.text),
                child: const Text("Sign in", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: () => Get.toNamed('/signup'),
                child: const Text("New here? Create an Account", style: TextStyle(color: Colors.white54)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _customField(TextEditingController ctrl, IconData icon, String hint, {bool isPass = false}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A2235), // Darker field background
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10),
      ),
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