import 'package:company_wifi_attendance/modules/company/set_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/widgets/location_card.dart';




class SetLocationView extends StatelessWidget {

  SetLocationView({super.key});

  final LocationController controller = Get.put(LocationController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Office Location Setup"),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: LocationCard(),
        ),
      ),

    );

  }

}