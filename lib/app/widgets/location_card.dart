import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../modules/company/set_controller.dart';



class LocationCard extends StatelessWidget {

  final LocationController controller = Get.find();

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [

            const Text(
              "Office Location",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
              ),
            ),

            const SizedBox(height: 20),

            Obx(() => Text(
                "Latitude: ${controller.latitude.value}"
            )),

            const SizedBox(height: 10),

            Obx(() => Text(
                "Longitude: ${controller.longitude.value}"
            )),

            const SizedBox(height: 20),

            Obx(() {

              if(controller.loading.value){
                return const CircularProgressIndicator();
              }

              return ElevatedButton(
                  onPressed: controller.saveLocation,
                  child: const Text("Save Current Location")
              );

            })

          ],
        ),
      ),
    );

  }
}