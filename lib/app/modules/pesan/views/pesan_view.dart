import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_mobile/app/modules/cart/models/cart_item.dart'; // Sesuaikan path jika perlu
import 'package:project_mobile/app/modules/pesan/controllers/pesan_controller.dart';
import 'package:project_mobile/app/routes/app_routes.dart';

class PesanView extends StatelessWidget {
  const PesanView({super.key});

  @override
  Widget build(BuildContext context) {
    // Mendapatkan instance dari PesanController
    final PesanController controller = Get.put(PesanController());

    // Mengambil data lokasi dari Get.arguments
    final Map<String, dynamic> locationData = Get.arguments ?? {};
    final String address = locationData['address'] ?? 'Select Delivery Address';
    final Map<String, double> coordinates = locationData['coordinates'] ?? {};

    // Set location setelah widget selesai dibangun menggunakan addPostFrameCallback
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.setLocation(address, newCoordinates: coordinates);
    });

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFFF5CB58),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Confirm Order',
              style: TextStyle(color: Colors.black),
            ),
          ],
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () async {
                final selectedLocation = await Get.toNamed(Routes.LOCATION);
                if (selectedLocation != null) {
                  controller.setLocation(
                    selectedLocation['address'],
                    newCoordinates: selectedLocation['coordinates'],
                  );
                }
              },
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() {
                      if (controller.coordinates.value != null) {
                        double latitude = controller.coordinates.value!['latitude'] ?? 0.0;
                        double longitude = controller.coordinates.value!['longitude'] ?? 0.0;
                        return Text(
                          "Lat: ${latitude.toStringAsFixed(6)}, Long: ${longitude.toStringAsFixed(6)}",
                          style: TextStyle(fontSize: 16),
                        );
                      } else {
                        return Text(
                          controller.location.value.isEmpty
                              ? "Select Delivery Address"
                              : controller.location.value,
                          style: TextStyle(fontSize: 16),
                        );
                      }
                    }),
                    Icon(Icons.edit_location, color: Colors.orange),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Order Summary',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.cartItems.length,
                itemBuilder: (context, index) {
                  final CartItem item = controller.cartItems[index];
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      children: [
                        // Hapus bagian untuk gambar di sini
                        SizedBox(
                          width: 50, // Menjaga struktur layout
                          height: 50,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.name),
                              Text('Quantity: ${item.quantity}'),
                            ],
                          ),
                        ),
                        Text('Rp ${item.price}'),
                        IconButton(
                          icon: Icon(Icons.remove_circle, color: Colors.red),
                          onPressed: () {
                            _showRemoveConfirmationDialog(context, controller, item);
                          },
                        ),
                      ],
                    ),
                  );
                },
              )),
            ),
            SizedBox(height: 10),
            _buildSummaryRow('Subtotal:', 'Rp ${controller.subtotal}'),
            _buildSummaryRow('Tax and Fees:', 'Rp ${controller.taxAndFees}'),
            _buildSummaryRow('Delivery:', 'Rp ${controller.delivery}'),
            Divider(),
            _buildSummaryRow('Total:', 'Rp ${controller.total}', isTotal: true),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Get.toNamed(Routes.DETAILS);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 50),
                ),
                child: Text('Pay Now'),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: isTotal ? 20 : 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
        Text(value, style: TextStyle(fontSize: isTotal ? 20 : 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }

  void _showRemoveConfirmationDialog(BuildContext context, PesanController controller, CartItem item) {
    Get.defaultDialog(
      title: "Remove Item",
      middleText: "Are you sure you want to remove ${item.name}?",
      onConfirm: () {
        var documentId = item.documentId;
        controller.removeCartItem(documentId!);
        Get.back(); // Close the dialog
      },
      onCancel: () => Get.back(),
    );
  }

  BottomNavigationBar _buildBottomNavigationBar() {
    return BottomNavigationBar(
      backgroundColor: Color(0xFFE95322),
      selectedItemColor: Colors.amber[300],
      unselectedItemColor: Colors.amber[100],
      showSelectedLabels: false,
      showUnselectedLabels: false,
      iconSize: 30,
      currentIndex: 0,
      onTap: (index) {
        if (index == 0) {
          Get.toNamed(Routes.HOMEPAGE);
        }
        if (index == 1) {
          Get.toNamed(Routes.ORDERS);
        }
        if (index == 2) {
          Get.toNamed(Routes.FAVORITE);
        }
        if (index == 3) {
          Get.toNamed(Routes.UTAMA);
        }
      },
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart),
          label: 'Orders',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite),
          label: 'Favorites',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle),
          label: 'Profile',
        ),
      ],
    );
  }
}
