import 'package:get/get.dart';
import '../../../app/data/models/attendance_model.dart';
import '../../app/services/local_storage_service.dart';

class CompanyListController extends GetxController {

  /// ===============================
  /// OBSERVABLES
  /// ===============================
  var employeeList = <AttendanceModel>[].obs;
  var filteredList = <AttendanceModel>[].obs;

  /// ✅ FIXED STORAGE KEY (COMPANY)
  final LocalStorageService storage =
  LocalStorageService(storageKey: "company_attendance");

  var searchQuery = ''.obs;
  var selectedDate = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadEmployees();
  }

  /// ===============================
  /// LOAD DATA
  /// ===============================
  Future<void> loadEmployees() async {
    final data = await storage.getAttendanceList();

    /// Latest first
    employeeList.value = data.reversed.toList();

    applyFilter();
  }

  /// ===============================
  /// SEARCH + FILTER
  /// ===============================
  void applyFilter() {
    List<AttendanceModel> temp = [...employeeList];

    /// 🔍 Search by name
    if (searchQuery.value.isNotEmpty) {
      temp = temp.where((e) =>
          e.name.toLowerCase().contains(
              searchQuery.value.toLowerCase())).toList();
    }

    /// 📅 Filter by date
    if (selectedDate.value.isNotEmpty) {
      temp = temp
          .where((e) => e.date == selectedDate.value)
          .toList();
    }

    filteredList.value = temp;
  }

  void search(String value) {
    searchQuery.value = value;
    applyFilter();
  }

  void filterByDate(String date) {
    selectedDate.value = date;
    applyFilter();
  }

  void clearFilter() {
    searchQuery.value = '';
    selectedDate.value = '';
    loadEmployees();
  }

  /// ===============================
  /// DELETE EMPLOYEE (SAFE)
  /// ===============================
  Future<void> deleteEmployee(int index) async {
    try {
      final item = filteredList[index];

      /// Remove correct item from main list
      employeeList.removeWhere((e) =>
      e.employeeId == item.employeeId &&
          e.date == item.date &&
          e.checkIn == item.checkIn);

      /// 🔄 Update storage
      await storage.clearAll();

      for (var e in employeeList) {
        await storage.saveAttendance(e);
      }

      applyFilter();

      Get.snackbar("Deleted", "Employee removed ✅");
    } catch (e) {
      Get.snackbar("Error", "Delete failed");
    }
  }

  /// ===============================
  /// SUMMARY
  /// ===============================
  int get totalPresent => employeeList.length;
}