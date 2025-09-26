import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class RateController extends GetxController {
  RxInt rating = 0.obs;
  RxString review = ''.obs;
  RxList<File> images = <File>[].obs;
  RxList<File> videos = <File>[].obs;
  RxBool isConnected = true.obs;

  final box = GetStorage(); // Menggunakan GetStorage untuk penyimpanan lokal

  @override
  void onInit() {
    super.onInit();
    checkConnectivity(); // Cek konektivitas saat controller diinisialisasi

    // Perbaikan pada bagian ini sesuai dengan perubahan API
    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      // Asumsikan hasil pertama adalah status konektivitas yang valid
      isConnected.value = result.isNotEmpty && result.first != ConnectivityResult.none;
    });
  }

  // Method untuk memeriksa konektivitas
  void checkConnectivity() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    isConnected.value = connectivityResult != ConnectivityResult.none;
  }

  // Method untuk submit review beserta gambar/video
  Future<void> submitReview() async {
    if (!isConnected.value) {
      Get.snackbar('No Internet', 'Review could not be submitted. Please check your connection.');
      // Simpan data secara lokal jika tidak ada koneksi
      saveReviewLocally();
      return;
    }

    try {
      List<String> imageUrls = [];
      for (var image in images) {
        String imageUrl = await uploadFile(image, 'jpg');
        imageUrls.add(imageUrl);
      }

      List<String> videoUrls = [];
      for (var video in videos) {
        String videoUrl = await uploadFile(video, 'mp4');
        videoUrls.add(videoUrl);
      }

      // Menyimpan data ke Firestore
      await FirebaseFirestore.instance.collection('reviews').add({
        'rating': rating.value,
        'review': review.value,
        'images': imageUrls,
        'videos': videoUrls,
        'timestamp': FieldValue.serverTimestamp(),
      });

      Get.snackbar('Success', 'Review submitted successfully!');
    } catch (e) {
      Get.snackbar('Error', 'Failed to submit review: $e');
    }
  }

  // Menyimpan review secara lokal jika tidak ada koneksi
  Future<void> saveReviewLocally() async {
    await box.write('pendingReview', {
      'rating': rating.value,
      'review': review.value,
      'images': images.map((e) => e.path).toList(),
      'videos': videos.map((e) => e.path).toList(),
    });
    Get.snackbar('Review Saved', 'Your review has been saved locally.');
  }

  // Fungsi upload file ke Firebase Storage
  Future<String> uploadFile(File file, String fileType) async {
    try {
      // Menentukan referensi untuk file di Firebase Storage
      String fileName = '${DateTime.now().millisecondsSinceEpoch}.$fileType';
      Reference storageRef = FirebaseStorage.instance.ref().child('uploads/$fileName');
      UploadTask uploadTask = storageRef.putFile(file);

      // Tunggu hingga upload selesai
      await uploadTask.whenComplete(() {});

      // Mendapatkan URL file yang telah di-upload
      String downloadUrl = await storageRef.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      throw 'Failed to upload file: $e';
    }
  }

  // Fungsi untuk memilih gambar
  Future<void> addImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      images.add(File(pickedFile.path));
    }
  }

  // Fungsi untuk memilih video
  Future<void> addVideo() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickVideo(source: ImageSource.gallery);
    if (pickedFile != null) {
      videos.add(File(pickedFile.path));
    }
  }

  // Fungsi untuk mengubah rating
  void setRating(int i) {
    rating.value = i;
  }

  // Fungsi untuk mengubah review
  void setReview(String text) {
    review.value = text;
  }
}