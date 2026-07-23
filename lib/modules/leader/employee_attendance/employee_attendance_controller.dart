import 'dart:io';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../app/data/models/attendance_model.dart';
import '../../../app/services/local_storage_service.dart';

class AttendanceController extends GetxController {

  /// ===============================
  /// OBSERVABLES
  /// ===============================
  var checkInTime = ''.obs;
  var checkOutTime = ''.obs;
  var location = ''.obs;
  var imageFile = Rx<File?>(null);
  var isLoading = false.obs;
  var employeeName = ''.obs;

  final ImagePicker _picker = ImagePicker();

  /// ✅ Proper Storage Key Integration
  final LocalStorageService storage =
  LocalStorageService(storageKey: "leader_attendance");

  int employeeId = 1;

  /// ===============================
  /// TIME & DATE
  /// ===============================
  String getCurrentTime() {
    return DateFormat('HH:mm:ss').format(DateTime.now());
  }

  String getCurrentDate() {
    return DateFormat('yyyy-MM-dd').format(DateTime.now());
  }

  /// ===============================
  /// STATUS LOGIC
  /// ===============================
  String getStatus(String checkInTime, String checkOutTime) {
    try {
      final now = DateTime.now();

      final inParts = checkInTime.split(":");
      final outParts = checkOutTime.split(":");

      final checkIn = DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(inParts[0]),
        int.parse(inParts[1]),
        int.parse(inParts[2]),
      );

      final checkOut = DateTime(
        now.year,
        now.month,
        now.day,
        int.parse(outParts[0]),
        int.parse(outParts[1]),
        int.parse(outParts[2]),
      );

      final lateLimit = DateTime(now.year, now.month, now.day, 10, 15);

      final workedHours = checkOut.difference(checkIn).inHours;

      if (checkIn.isAfter(lateLimit)) {
        return "Late";
      }

      if (workedHours >= 8) {
        return "Present";
      }

      if (workedHours >= 4) {
        return "Half Day";
      }

      return "Absent";
    } catch (e) {
      print("Status Error: $e");
      return "Absent";
    }
  }

  /// ===============================
  /// LOCATION
  /// ===============================
  Future<void> getLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        Get.snackbar("Error", "Location OFF hai");
        return;
      }

      LocationPermission permission =
      await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar("Error", "Permission permanently denied");
        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      location.value =
      "Lat: ${position.latitude}, Lng: ${position.longitude}";
    } catch (e) {
      Get.snackbar("Error", "Location error");
    }
  }

  /// ===============================
  /// CAMERA
  /// ===============================
  Future<void> captureSelfie() async {
    try {
      final pickedFile =
      await _picker.pickImage(source: ImageSource.camera);

      if (pickedFile != null) {
        imageFile.value = File(pickedFile.path);
      }
    } catch (e) {
      Get.snackbar("Error", "Camera error");
    }
  }

  /// ===============================
  /// CHECK-IN
  /// ===============================
  Future<void> checkIn() async {
    await getLocation();
    await captureSelfie();

    if (location.value.isNotEmpty && imageFile.value != null) {
      checkInTime.value = getCurrentTime();
      Get.snackbar("Success", "Checked In ✅");
    } else {
      Get.snackbar("Error", "Location aur selfie required hai");
    }
  }

  /// ===============================
  /// CHECK-OUT
  /// ===============================
  Future<void> checkOut() async {
    if (checkInTime.value.isEmpty) {
      Get.snackbar("Error", "Pehle Check-In karo");
      return;
    }

    checkOutTime.value = getCurrentTime();
    Get.snackbar("Success", "Checked Out ✅");
  }

  /// ===============================
  /// SUBMIT ATTENDANCE
  /// ===============================
  Future<void> submitAttendance() async {
    if (employeeName.value.isEmpty ||
        checkInTime.value.isEmpty ||
        checkOutTime.value.isEmpty ||
        location.value.isEmpty ||
        imageFile.value == null) {
      Get.snackbar("Error", "Sab fields required hain");
      return;
    }

    try {
      isLoading.value = true;

      /// ✅ Save Image Locally
      String imagePath =
      await storage.saveImage(imageFile.value!);

      /// ✅ Generate Status
      String status = getStatus(
        checkInTime.value,
        checkOutTime.value,
      );

      /// ✅ Create Model
      AttendanceModel model = AttendanceModel(
        employeeId: employeeId,
        name: employeeName.value,
        date: getCurrentDate(),
        checkIn: checkInTime.value,
        checkOut: checkOutTime.value,
        location: location.value,
        imagePath: imagePath,
        status: status,
      );

      /// ✅ Save Attendance in Local Storage
      await storage.saveAttendance(model);

      Get.snackbar("Success", "Attendance Saved ✅");

      resetFields();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// ===============================
  /// RESET
  /// ===============================
  void resetFields() {
    employeeName.value = '';
    checkInTime.value = '';
    checkOutTime.value = '';
    location.value = '';
    imageFile.value = null;
  }
}