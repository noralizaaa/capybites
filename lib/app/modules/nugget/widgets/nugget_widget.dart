import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Pastikan path benar
import 'package:project_mobile/app/modules/Onion/controllers/onion_controller.dart';
import 'package:project_mobile/app/routes/app_routes.dart';
import '../../webview/webviewpage.dart';

class NuggetWidget extends StatelessWidget {
  final OnionController controller = Get.find<OnionController>();

  NuggetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  'assets/images/nugget.png', // Pastikan path gambar benar
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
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
                      backgroundColor: Colors.orange, // Warna tombol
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
            SizedBox(height: 16),
            Text(
              'Capybara Nugget',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'These perfectly chicken nugget are crispy on the outside and fluffy on the inside, offering a delightful texture in every bite.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => Text(
                  'Rp ${controller.totalPrice.value}',
                  style: TextStyle(fontSize: 24, color: Colors.orange),
                )),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.remove),
                      onPressed: controller.decreaseQuantity,
                    ),
                    Obx(() => Text(
                      '${controller.quantity.value}',
                      style: TextStyle(fontSize: 20),
                    )),
                    IconButton(
                      icon: Icon(Icons.add),
                      onPressed: controller.increaseQuantity,
                    ),
                  ],
                )
              ],
            ),
            Divider(),
            Text(
              'Toppings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Obx(() {
              return Column(
                children: controller.toppings.keys.map((topping) {
                  return ListTile(
                    title: Text(topping),
                    trailing: Text('+Rp ${controller.toppings[topping]}'),
                  );
                }).toList(),
              );
            }),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await controller.addToCart();
                  Get.toNamed(Routes.CART);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Add to Cart',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
