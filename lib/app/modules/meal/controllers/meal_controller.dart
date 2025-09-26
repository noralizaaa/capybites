import 'package:get/get.dart';
import 'package:project_mobile/app/modules/meal/models/meal_item_model.dart';


class MealController extends GetxController {
  var mealItems = <MealItem>[
    MealItem(
      name: 'Capybara Burger',
      description: 'Beef Burger with a capybara-like look.',
      price: '35.000',
      rating: 5.0,
      imageUrl: 'assets/images/burger.png',
    ),
    MealItem(
      name: 'Capybara Rice Burger',
      description: 'Chicken Burger with bun made from rice shaped like capybara.',
      price: '40.000',
      rating: 4.8,
      imageUrl: 'assets/images/rice.png',
    ),
  ].obs;
}