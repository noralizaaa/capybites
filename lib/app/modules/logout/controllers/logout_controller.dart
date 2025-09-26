// logout_controller.dart
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project_mobile/app/routes/app_routes.dart';

class LogoutController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> logout() async {
    try {
      await _auth.signOut(); // Sign out from Firebase
      Get.offAllNamed(Routes.HOME); // Redirect to the login page
    } catch (e) {
      Get.snackbar("Logout Failed", e.toString());
    }
  }

  void cancel() {
    Get.back(); // Close the dialog without logging out
  }
}
