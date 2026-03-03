import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../../app/data/database/database_helper.dart';

class LeaderAttendanceController extends GetxController {

  TextEditingController name = TextEditingController();
  TextEditingController department = TextEditingController();

  var latitude = "".obs;
  var longitude = "".obs;

  var checkIn = "".obs;
  var checkOut = "".obs;
  var status = "".obs;

  double officeLat = 28.58587733071429;
  double officeLng = 77.31272500313766;

  Future getLocation() async {

    LocationPermission permission = await Geolocator.requestPermission();

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    latitude.value = position.latitude.toString();
    longitude.value = position.longitude.toString();
  }

  double calculateDistance(double lat,double lng){

    return Geolocator.distanceBetween(
        officeLat,
        officeLng,
        lat,
        lng
    );
  }

  Future markCheckIn() async {

    await getLocation();

    double distance = calculateDistance(
        double.parse(latitude.value),
        double.parse(longitude.value)
    );

    if(distance > 100){

      Get.snackbar("Error","You are outside office location");

      return;
    }

    DateTime now = DateTime.now();

    checkIn.value = TimeOfDay.now().format(Get.context!);

    // Office Time
    DateTime officeTime = DateTime(
        now.year,
        now.month,
        now.day,
        10,
        0,
        0
    );

    if(now.isBefore(officeTime) || now.isAtSameMomentAs(officeTime)){

      status.value = "Present";

    }else{

      Duration lateDuration = now.difference(officeTime);

      int hours = lateDuration.inHours;
      int minutes = lateDuration.inMinutes.remainder(60);
      int seconds = lateDuration.inSeconds.remainder(60);

      status.value = "Late : ${hours}h ${minutes}m ${seconds}s";

    }

  }

  Future markCheckOut() async {

    checkOut.value = TimeOfDay.now().format(Get.context!);

  }

  Future saveAttendance() async {

    final db = await DatabaseHelper.instance.database;

    String todayDate =
        "${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}";

    await db.insert("leaders", {

      "name": name.text,
      "department": department.text,
      "date": todayDate,
      "checkIn": checkIn.value,
      "checkOut": checkOut.value,
      "status": status.value,
      "latitude": latitude.value,
      "longitude": longitude.value

    });

    Get.snackbar("Success","Attendance Saved Successfully");

  }

}