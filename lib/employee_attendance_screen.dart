import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:get/get.dart';

import 'location_service.dart';
import 'firebase_service.dart';

class EmployeeAttendanceScreen extends StatefulWidget {
  const EmployeeAttendanceScreen({super.key});

  @override
  State<EmployeeAttendanceScreen> createState() =>
      _EmployeeAttendanceScreenState();
}

class _EmployeeAttendanceScreenState
    extends State<EmployeeAttendanceScreen> {

  String resultText = "Location Checking...";
  IconData statusIcon = Icons.location_searching;
  Color statusColor = Colors.blueGrey;

  late Box attendanceBox;
  bool isProcessing = false;

  @override
  void initState() {
    super.initState();
    initHive();

    Future.delayed(const Duration(milliseconds: 500), () {
      checkAttendance();
    });
  }

  Future<void> initHive() async {
    attendanceBox = Hive.box('attendanceBox');
  }

  Future<void> checkAttendance() async {

    if (isProcessing) return;
    isProcessing = true;

    try {

      print("STEP 1: Checking GPS...");
      final gpsOn = await LocationService.isLocationEnabled();
      if (!gpsOn) {
        updateUI("❌ GPS OFF hai", Icons.gps_off, Colors.red);
        return;
      }

      print("STEP 2: Request Permission...");
      final permission = await LocationService.requestPermission();
      if (!permission) {
        updateUI("❌ Location permission denied", Icons.lock, Colors.red);
        return;
      }

      print("STEP 3: Getting Employee Location...");
      final empPosition = await LocationService.getCurrentLocation();

      print("Employee Lat: ${empPosition.latitude}");
      print("Employee Lng: ${empPosition.longitude}");

      print("STEP 4: Fetching Office Location...");
      final officeData =
      await FirebaseService.getOfficeLocation("company_001");

      if (officeData == null) {
        updateUI("❌ Office location nahi mili", Icons.error, Colors.red);
        return;
      }

      final officeLat = (officeData['latitude'] as num).toDouble();
      final officeLng = (officeData['longitude'] as num).toDouble();
      final allowedRadius = (officeData['radius'] as num).toDouble();

      print("Office Lat: $officeLat");
      print("Office Lng: $officeLng");
      print("Allowed Radius: $allowedRadius");

      print("STEP 5: Calculating Distance...");
      final distance = LocationService.calculateDistance(
        startLat: officeLat,
        startLng: officeLng,
        endLat: empPosition.latitude,
        endLng: empPosition.longitude,
      );

      print("Distance: $distance");

      if (distance <= allowedRadius) {

        updateUI(
          "✅ ATTENDANCE APPROVED\nDistance: ${distance.toStringAsFixed(1)} m\nInside Office",
          Icons.verified_rounded,
          Colors.green,
        );

        await attendanceBox.add({
          'name': 'Arasad Alam',
          'time': DateTime.now().toString(),
        });

        await Future.delayed(const Duration(seconds: 2));

        if (!mounted) return;

        print("STEP 6: Navigating to Login...");
        Get.offAllNamed('/login');

      } else {

        updateUI(
          "❌ ATTENDANCE REJECTED\nDistance: ${distance.toStringAsFixed(1)} m\nOutside Office",
          Icons.cancel_rounded,
          Colors.redAccent,
        );

      }

    } catch (e, stack) {

      print("ERROR OCCURRED: $e");
      print(stack);

      updateUI("❌ Error Occurred", Icons.error, Colors.red);

    } finally {
      isProcessing = false;
    }
  }

  void updateUI(String text, IconData icon, Color color) {
    if (!mounted) return;
    setState(() {
      resultText = text;
      statusIcon = icon;
      statusColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.25),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(statusIcon, size: 90, color: statusColor),
                      const SizedBox(height: 20),
                      Text(
                        resultText,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 17,
                          height: 1.5,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}