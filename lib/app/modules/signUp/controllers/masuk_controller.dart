import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_mobile/app/routes/app_routes.dart';

class MasukController extends GetxController {
  // Form input controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Function to validate email
  bool isValidEmail(String email) {
    String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(email);
  }

  // Sign Up Function
  Future<void> signUp() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    // Basic input validation
    if (!isValidEmail(email)) {
      Get.snackbar("Invalid Email", "Please enter a valid email address.");
      return;
    }
    if (password.length < 6) {
      Get.snackbar("Invalid Password", "Password must be at least 6 characters.");
      return;
    }

    try {
      // Create user with email and password
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Additional steps (e.g., save to Firestore) can be added here

      Get.offNamed(Routes.HOMEPAGE);
      Get.snackbar("Sign Up Successful", "You have been registered successfully!");
    } catch (e) {
      Get.snackbar("Sign Up Failed", e.toString());
    }
  }
}
