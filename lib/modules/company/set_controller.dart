import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import '../../app/data/models/location_model.dart';
import '../../app/data/repository/location_repository.dart';
import '../../app/services/location_service.dart';

class LocationController extends GetxController {

  final LocationService _locationService = LocationService();
  final LocationRepository _repository = LocationRepository();

  RxDouble latitude = 0.0.obs;
  RxDouble longitude = 0.0.obs;

  RxBool loading = false.obs;

  Future<void> saveLocation() async {

    try {

      loading.value = true;

      Position position = await _locationService.getCurrentLocation();

      latitude.value = position.latitude;
      longitude.value = position.longitude;

      LocationModel location = LocationModel(
          latitude: latitude.value,
          longitude: longitude.value, time: ''
      );

      await _repository.saveOfficeLocation(location);

      Get.snackbar(
          "Success",
          "Office Location Saved"
      );

    } catch (e) {

      Get.snackbar(
          "Error",
          e.toString()
      );

    } finally {

      loading.value = false;

    }

  }

}