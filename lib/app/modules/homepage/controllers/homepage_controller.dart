import 'package:get/get.dart';

class HomePageController extends GetxController {
  // Example data for categories and best sellers
  var bestSellers = [
    {'name': 'Capybara Burger', 'image': 'assets/images/burger.png'},
    {'name': 'Capybara Rice Burger', 'image': 'assets/images/rice.png'},
    {'name': 'Capybara Macaroon', 'image': 'assets/images/macaroon.png'},
    {'name': 'Chocolate Ice', 'image': 'assets/images/coklat.png'},
  ].obs;

  var recommended = [
    {'name': 'Capybara Burger', 'image': 'assets/images/burger.png', 'price': 5.0},
    {'name': 'Coffee', 'image': 'assets/images/coffee.png', 'price': 6.0},
  ].obs;


}