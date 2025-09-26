import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  var isPasswordVisible = false.obs;
  var isConnected = true.obs; // Status koneksi internet

  final storage = GetStorage(); // Untuk penyimpanan lokal

  @override
  void onInit() {
    super.onInit();
    _checkConnectivity(); // Periksa koneksi saat inisialisasi
  }

  // Cek koneksi secara real-time
  void _checkConnectivity() {
    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) {
      // Ambil status koneksi terakhir
      ConnectivityResult lastResult = results.isNotEmpty ? results.last : ConnectivityResult.none;

      isConnected.value = lastResult != ConnectivityResult.none;
      if (isConnected.value) {
        Get.snackbar("Koneksi", "Tersambung ke internet");
        _syncLocalData();
      } else {
        Get.snackbar("Koneksi", "Tidak ada koneksi internet");
      }
    });
  }

  // Sinkronisasi data lokal ke Firestore
  void _syncLocalData() async {
    final localData = storage.read("pending_uploads");
    if (localData != null) {
      try {
        // Simulasikan upload data ke Firestore
        await FirebaseAuth.instance.currentUser?.updateProfile(displayName: localData);
        storage.remove("pending_uploads");
        Get.snackbar("Upload", "Data berhasil disinkronkan", snackPosition: SnackPosition.BOTTOM);
      } catch (e) {
        Get.snackbar("Error", "Gagal sinkronisasi data: \$e", snackPosition: SnackPosition.BOTTOM);
      }
    }
  }

  // Upload data ke Firestore dengan fallback ke lokal
  void uploadData(String data) async {
    if (isConnected.value) {
      try {
        // Simulasikan upload ke Firestore
        await FirebaseAuth.instance.currentUser?.updateProfile(displayName: data);
        Get.snackbar("Upload", "Data berhasil diupload", snackPosition: SnackPosition.BOTTOM);
      } catch (e) {
        Get.snackbar("Error", "Gagal upload: \$e", snackPosition: SnackPosition.BOTTOM);
      }
    } else {
      storage.write("pending_uploads", data);
      Get.snackbar("Upload", "Tidak ada koneksi, data disimpan lokal", snackPosition: SnackPosition.BOTTOM);
    }
  }

  // Toggles password visibility
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  // Email and password login
  void loginWithEmail(String email, String password) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email, password: password);
      Get.snackbar("Success", "Logged in successfully!", snackPosition: SnackPosition.BOTTOM);
      Get.toNamed('/homepage');
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }

  // Google login function
  void loginWithGoogle() async {
    Get.snackbar("Google Sign-In", "Google Sign-In triggered", snackPosition: SnackPosition.BOTTOM);
  }

  // Reset password
  void resetPassword(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      Get.snackbar("Password Reset", "Password reset email sent!", snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }

  // Navigate to registration page
  void goToRegistration() {
    Get.toNamed('/registrasi');
  }
}