import 'package:get/get.dart';
import 'package:project_mobile/app/modules/search/models/search_model.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';

class MySearchController extends GetxController {
  var searchItems = <Search>[].obs;
  var categories = <String>['Chicken', 'Beef', 'Fish'].obs;

  // Speech-to-Text dependencies
  final stt.SpeechToText _speech = stt.SpeechToText();
  final TextEditingController searchController = TextEditingController();
  var isListening = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Dummy data for Search Results
    searchItems.addAll([
      Search(
        name: 'Kari Ayam',
        description: 'Curry with chicken and more',
        imageUrl: 'assets/images/curry.png',
        price: 25000,
        rating: 4.7,
      ),
      Search(
        name: 'Ayam Geprek',
        description: 'Crispy fried chicken smashed and topped with spicy sambal.',
        imageUrl: 'assets/images/geprek.png',
        price: 20000,
        rating: 4.7,
      ),
      Search(
        name: 'Sate Ayam',
        description: 'Delicious chicken skewers grilled to perfection, served with peanut sauce.',
        imageUrl: 'assets/images/sate.png',
        price: 25000,
        rating: 4.7,
      ),
    ]);
  }

  // Method to start listening to the user's speech
  Future<void> listen() async {
    // Request microphone permission
    var status = await Permission.microphone.request();
    if (status.isGranted) {
      if (!_speech.isListening) {
        bool available = await _speech.initialize(
          onStatus: (val) => isListening.value = _speech.isListening,
          onError: (val) => print("Speech recognition error: $val"),
        );
        if (available) {
          _speech.listen(onResult: (val) {
            searchController.text = val.recognizedWords;
          });
        }
      } else {
        _speech.stop();
      }
    } else {
      print("Microphone permission denied");
    }
  }
}
