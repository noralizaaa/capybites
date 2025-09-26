import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/location_controller.dart';
import '../widgets/location_search_box.dart';

class LocationView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LocationController controller = Get.find<LocationController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Select Location'),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () => controller.getUserLocation(),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Google Maps
          Obx(() => GoogleMap(
            onMapCreated: controller.onMapCreated,
            initialCameraPosition: controller.initialCameraPosition,
            onTap: controller.onMapTap,
            markers: {
              Marker(
                markerId: MarkerId('selected-location'),
                position: controller.userPosition.value,
              ),
            },
          )),
          // Middle Section
          Positioned.fill(
            child: Center(
              child: Container(
                color: Colors.white.withOpacity(0.8),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                margin: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Titik Koordinat',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                    Obx(() => Text(
                      '${controller.userPosition.value.latitude.toStringAsFixed(6)}, '
                          '${controller.userPosition.value.longitude.toStringAsFixed(6)}',
                      style: TextStyle(fontSize: 16),
                    )),
                    SizedBox(height: 20),
                    Obx(() => controller.isLoading.value
                        ? CircularProgressIndicator()
                        : ElevatedButton(
                      onPressed: () => controller.getUserLocation(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                      ),
                      child: Text('Cari Lokasi'),
                    )),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        final latitude = controller.userPosition.value.latitude;
                        final longitude = controller.userPosition.value.longitude;

                        final googleMapsUrl = Uri.parse(
                            "https://www.google.com/maps?q=$latitude,$longitude");

                        if (await canLaunchUrl(googleMapsUrl)) {
                          await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
                        } else {
                          Get.snackbar(
                            'Error',
                            'Could not open Google Maps.',
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                      ),
                      child: Text('Buka Google Maps'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Bottom Section (Address and Confirm Button)
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Obx(() => Container(
                  padding: EdgeInsets.all(12),
                  color: Colors.white,
                  child: Text(
                    controller.selectedAddress.value.isEmpty
                        ? 'Select a location on the map'
                        : controller.selectedAddress.value,
                    style: TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                )),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    // Navigasi ke halaman "pesan" dengan koordinat
                    Get.toNamed(
                      '/pesan',
                      arguments: {
                        'latitude': controller.userPosition.value.latitude,
                        'longitude': controller.userPosition.value.longitude,
                        'address': controller.selectedAddress.value,  // Kirimkan alamat juga
                      },
                    );
                  },
                  child: Text('Confirm Location'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
