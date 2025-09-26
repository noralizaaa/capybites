import 'package:get/get.dart';
import 'package:project_mobile/app/modules/snack/models/snack_item_model.dart';


class SnackController extends GetxController {
  var snackItems = <SnackItem>[
    SnackItem(
      name: 'Capybara Macaroon',
      description: 'Crispy, sweet macaroon, perfect for snacking.',
      price: '35.000',
      rating: 4.7,
      imageUrl: 'assets/images/macaroon.png',
    ),
    SnackItem(
      name: 'Capybara Nugget',
      description: 'These perfectly chicken nugget are crispy on the outside and fluffy on the inside, offering a delightful texture in every bite.',
      price: '25.000',
      rating: 4.4,
      imageUrl: 'assets/images/nugget.png',
    ),
  ].obs;
}