import 'package:get/get.dart';
import 'package:project_mobile/app/modules/drink/models/drink_item_model.dart';

class DrinkController extends GetxController {
  var drinkItems = <DrinkItem>[
    DrinkItem(
      name: 'Coffee',
      description: 'Coffee with bear shape ice',
      price: '35.000',
      rating: 5.0,
      imageUrl: 'assets/images/coffee.png',
    ),
    DrinkItem(
      name: 'Chocolate Ice',
      description: 'Pure Chocolate With Ice',
      price: '35.000',
      rating: 4.0,
      imageUrl: 'assets/images/chocolate.png',
    ),
  ].obs;
}