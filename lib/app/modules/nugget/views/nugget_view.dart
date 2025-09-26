import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_mobile/app/modules/cart/controllers/cart_controller.dart';
import 'package:project_mobile/app/modules/cart/models/cart_item.dart';
import '../../webview/webviewpage.dart';

class NuggetView extends StatelessWidget {
  final CartController cartController = Get.put(CartController());
  final RxInt quantity = 1.obs;
  final int basePrice = 35000;
  final RxInt totalPrice = 35000.obs;

  // Toppings with selection state
  final RxMap<String, bool> toppings = {
    "Sauce": false,
    "Cheese": false,
    "Lettuce": false,
    "Pickle": false,
  }.obs;

  // Topping prices
  final Map<String, int> toppingPrices = {
    "Sauce": 5000,
    "Cheese": 5000,
    "Lettuce": 5000,
    "Pickle": 5000
  };

  NuggetView({super.key}) {
    // Update the total price when the toppings or quantity changes
    ever(quantity, (_) => updateTotalPrice());
    ever(toppings, (_) => updateTotalPrice());
  }

  // Calculate total price based on selected toppings and quantity
  void updateTotalPrice() {
    int toppingTotal = toppings.entries
        .where((entry) => entry.value)
        .fold(0, (sum, entry) => sum + toppingPrices[entry.key]!);

    totalPrice.value = (basePrice + toppingTotal) * quantity.value;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Capybara Nugget'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image and Hitung Kalori button
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15.0),
                    child: Image.asset(
                      'assets/images/nugget.png',
                      width: double.infinity,
                      height: 200.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigasi ke halaman WebView untuk kalkulator kalori
                        Get.to(() => WebViewPage(
                          url: 'https://www.webmd.com/diet/healthtool-food-calorie-counter',
                        ));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        'Hitung Kalori',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                'Capybara Nugget',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              Obx(() => Text(
                'Rp ${totalPrice.value}',
                style: TextStyle(fontSize: 18, color: Colors.red),
              )),
              SizedBox(height: 5),
              Text(
                'These perfectly chicken nugget are crispy on the outside and fluffy on the inside, offering a delightful texture in every bite.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              SizedBox(height: 10),

              // Toppings selection
              Text('Toppings (Optional)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Column(
                children: toppings.keys.map((topping) {
                  return Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: toppings[topping],
                            onChanged: (bool? selected) {
                              toppings[topping] = selected ?? false;
                            },
                          ),
                          Text(topping, style: TextStyle(fontSize: 16)),
                          SizedBox(width: 5),
                          Text(
                            '+ Rp ${toppingPrices[topping]}',
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                        ],
                      ),
                    ],
                  ));
                }).toList(),
              ),

              SizedBox(height: 20),

              // Quantity selector and Add to Cart button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (quantity.value > 1) {
                            quantity.value--;
                          }
                        },
                        icon: Icon(Icons.remove_circle_outline),
                      ),
                      Obx(() => Text('${quantity.value}', style: TextStyle(fontSize: 18))),
                      IconButton(
                        onPressed: () {
                          quantity.value++;
                        },
                        icon: Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Collect only the selected toppings
                      var selectedToppings = toppings.entries
                          .where((entry) => entry.value)
                          .map((entry) => entry.key)
                          .toList();

                      // Create a CartItem with selected toppings
                      var newItem = CartItem(
                        name: 'Capybara Nugget',
                        price: totalPrice.value,
                        quantity: quantity.value,
                        image: 'assets/images/nugget.png',
                        date: DateTime.now().toString(),
                        toppings: selectedToppings, // Pass selected toppings
                      );

                      // Add the item to the cart
                      cartController.addCartItem(newItem);
                      Get.snackbar("Success", "Capybara Nugget added to cart with toppings");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.shopping_cart),
                        SizedBox(width: 5),
                        Text('Add to Cart'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
