import 'package:get/get.dart';
import '../../../app/data/models/attendance_model.dart';
import '../../../app/services/local_storage_service.dart';

class DateWiseAttendanceController extends GetxController {

  /// ===============================
  /// STORAGE (LEADER)
  /// ===============================
  final LocalStorageService storage =
  LocalStorageService(storageKey: "leader_attendance");

  /// ===============================
  /// OBSERVABLE
  /// ===============================
  var groupedData = <String, Map<String, int>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  /// ===============================
  /// LOAD & GROUP DATA
  /// ===============================
  Future<void> loadData() async {
    try {
      final data = await storage.getAttendanceList();

      Map<String, Map<String, int>> temp = {};

      for (var item in data) {

        /// Initialize date entry
        temp.putIfAbsent(item.date, () => {
          "Present": 0,
          "Absent": 0,
          "Late": 0,
          "Half Day": 0,
        });

        /// Count status safely
        if (temp[item.date]!.containsKey(item.status)) {
          temp[item.date]![item.status] =
              temp[item.date]![item.status]! + 1;
        } else {
          /// fallback (unknown status)
          temp[item.date]!["Absent"] =
              temp[item.date]!["Absent"]! + 1;
        }
      }

      /// Latest date first
      groupedData.value = Map.fromEntries(
        temp.entries.toList().reversed,
      );

    } catch (e) {
      Get.snackbar("Error", "Data load failed");
    }
  }
}