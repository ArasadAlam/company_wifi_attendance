import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'geo_report_controller.dart';

class GeoReportView extends GetView<GeoReportController> {
  const GeoReportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        title: const Text("Geo Report"),
        centerTitle: true,
        backgroundColor: Colors.orange,
        elevation: 0,
      ),

      body: Column(
        children: [
          _headerCard(),
          Expanded(child: _geoList()),
        ],
      ),
    );
  }

  /// 🔶 HEADER CARD (Dashboard Style)
  Widget _headerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Live Geo Tracking",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Employee location & movement",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  /// 📍 GEO LIST
  Widget _geoList() {
    return Obx(() {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.geoReportList.length,
        itemBuilder: (context, index) {
          final data = controller.geoReportList[index];
          return _geoCard(data as Map<String, dynamic>);
        },
      );
    });
  }

  /// 🧾 GEO CARD (TextCard Style)
  Widget _geoCard(Map<String, dynamic> data) {

    Color statusColor;

    switch (data['status']) {
      case "On Site":
        statusColor = Colors.green;
        break;
      case "Traveling":
        statusColor = Colors.blue;
        break;
      case "Late":
        statusColor = Colors.orange;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(2, 3),
          )
        ],
      ),
      child: Row(
        children: [

          /// 📍 LOCATION ICON
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.orange.shade100,
            child: const Icon(Icons.location_on, color: Colors.orange),
          ),

          const SizedBox(width: 15),

          /// 📄 DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  data['name'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 5),

                Row(
                  children: [
                    const Icon(Icons.place, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      data['location'],
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                Text(
                  "Time: ${data['time']}",
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          /// STATUS BADGE
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              data['status'],
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}