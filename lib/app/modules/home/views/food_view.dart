// views/food_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';
import '../controllers/food_controller.dart';

class FoodView extends GetView<FoodController> {
  const FoodView({super.key});

  @override
  Widget build(BuildContext context) {
    // Menunggu selama 3 detik sebelum berpindah ke halaman lain
    Future.delayed(const Duration(seconds: 5), () {
      // Setelah 3 detik, pindah ke halaman bagian dua
      Get.toNamed(Routes.BAGIAN_DUA);
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFFE082), // Warna latar belakang kuning terang
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Teks yang akan ditampilkan di atas gambar dan indikator loading
            const Text(
              'Welcome to CapyBites!', // Teks di depan splash screen
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.orange, // Warna teks
              ),
            ),
            const SizedBox(height: 20), // Memberikan jarak antara teks dan gambar
            // Efek fade-in dengan AnimatedOpacity
            AnimatedOpacity(
              opacity: 1.0, // Fade-In ke 1
              duration: const Duration(seconds: 2), // Durasi animasi
              child: Image.asset(
                'assets/images/capybara.png', // Gambar capybara
                height: 200,
              ),
            ),
            const SizedBox(height: 20),
            // Indikator loading yang akan muncul setelah fade-in selesai
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
            ),
          ],
        ),
      ),
    );
  }
}