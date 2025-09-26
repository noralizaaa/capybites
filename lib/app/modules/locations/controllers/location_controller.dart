import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class LocationController extends GetxController {
  late GoogleMapController mapController;

  // Posisi awal peta
  var initialCameraPosition = CameraPosition(
    target: LatLng(-6.200000, 106.816666),
    zoom: 12,
  );

  // Posisi pengguna
  var userPosition = LatLng(-6.200000, 106.816666).obs;

  // Alamat yang dipilih
  var selectedAddress = ''.obs;

  // Status loading
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getUserLocation(); // Ambil lokasi saat aplikasi dimulai
  }

  // Mendapatkan lokasi real-time pengguna
  Future<void> getUserLocation() async {
    isLoading.value = true;

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        throw Exception('Location service not enabled');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permission denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permission denied forever');
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );

      userPosition.value = LatLng(position.latitude, position.longitude);

      // Pindahkan kamera peta ke lokasi baru
      mapController.animateCamera(CameraUpdate.newLatLng(userPosition.value));
    } catch (e) {
      Get.snackbar('Error', 'Failed to get location: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Pindah lokasi saat pengguna memilih titik di peta
  void onMapTap(LatLng position) {
    userPosition.value = position;
  }

  // Simpan instance controller peta
  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }
}
