import 'package:get/get.dart';

class GeoReportController extends GetxController {

  /// Dummy Geo Tracking Data
  var geoReportList = [
    {
      "name": "John Doe",
      "location": "New Delhi",
      "time": "09:15 AM",
      "status": "On Site",
    },
    {
      "name": "Ali Khan",
      "location": "Mumbai",
      "time": "09:45 AM",
      "status": "Traveling",
    },
    {
      "name": "Sara Ahmed",
      "location": "Bangalore",
      "time": "10:05 AM",
      "status": "Late",
    },
    {
      "name": "Rahul Singh",
      "location": "Hyderabad",
      "time": "08:55 AM",
      "status": "On Site",
    },
  ].obs;

}