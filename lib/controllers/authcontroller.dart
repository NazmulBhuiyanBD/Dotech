import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {
  // Mock Database
  final RxList<Map<String, String>> _users = <Map<String, String>>[
    {"username": "Nazmul", "password": "1"} // Default test user
  ].obs;

  var isLoggedIn = false.obs;
  var currentUser = "Guest".obs;

  // LOGIN LOGIC
  void login(String username, String password) {
    if (username.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Please fill all fields",
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }

    final user = _users.firstWhere(
      (u) => u['username'] == username && u['password'] == password,
      orElse: () => {},
    );

    if (user.isNotEmpty) {
      isLoggedIn.value = true;
      currentUser.value = username;
      Get.offAllNamed('/marketplace'); // Go to Home and clear navigation stack
    } else {
      Get.snackbar("Login Failed", "Invalid username or password",
          snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.redAccent, colorText: Colors.white);
    }
  }

  // SIGNUP LOGIC
  void signup(String username, String password) {
    if (username.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Fields cannot be empty", backgroundColor: Colors.orange);
      return;
    }

    // Check if user exists
    bool exists = _users.any((u) => u['username'] == username);
    if (exists) {
      Get.snackbar("Error", "Username already taken", backgroundColor: Colors.redAccent, colorText: Colors.white);
    } else {
      _users.add({"username": username, "password": password});
      Get.snackbar("Success", "Account created! You can login now.", backgroundColor: Colors.green, colorText: Colors.white);
      Get.toNamed('/login'); // Move to login after signup
    }
  }

  // LOGOUT
  void logout() {
    isLoggedIn.value = false;
    currentUser.value = "";
    Get.offAllNamed('/login');
  }
}