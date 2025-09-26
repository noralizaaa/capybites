import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_tts/flutter_tts.dart';  // Import flutter_tts
import 'package:project_mobile/app/modules/confirms/controllers/confirm_controller.dart';

class ConfirmView extends GetView<ConfirmController> {
  const ConfirmView({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi FlutterTts
    FlutterTts flutterTts = FlutterTts();

    // Penyesuaian suara
    flutterTts.setLanguage("en-US"); // Menetapkan bahasa menjadi bahasa Inggris
    flutterTts.setSpeechRate(0.5);   // Kecepatan bicara (0.0 - 1.0)
    flutterTts.setPitch(1.0);       // Tinggi rendah suara (0.0 - 1.0)

    // Memutar suara teks saat tampilan dimuat
    flutterTts.speak("Payment Successful! Your payment has been processed successfully.");

    return Scaffold(
      backgroundColor: Color(0xFFF5CB58), // Background color sesuai gambar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.red),
          onPressed: () {
            Get.back(); // Navigasi kembali
          },
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black, width: 2),
                ),
                child: Center(
                  child: Icon(
                    Icons.check,
                    size: 70,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 30),
              Text(
                'Order Confirmed!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Your order has been placed successfully',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Spacer(),
              Text(
                'If you have any questions, please reach out directly to our customer support',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}