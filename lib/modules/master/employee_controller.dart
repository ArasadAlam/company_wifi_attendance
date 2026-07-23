import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_employee_service.dart';

class EmployeeController extends GetxController {

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxList<QueryDocumentSnapshot> employees = <QueryDocumentSnapshot>[].obs;

  final FirebaseEmployeeService service = FirebaseEmployeeService();

  @override
  void onInit() {
    super.onInit();
    fetchEmployees();
  }

  void fetchEmployees() {
    _firestore.collection("employees").snapshots().listen((snapshot) {
      employees.value = snapshot.docs;
    });
  }

  /// DELETE
  Future<void> deleteEmployee(String id) async {
    await service.deleteEmployee(id);
  }

  /// UPDATE
  Future<void> updateEmployee(String id, Map<String,dynamic> data) async {
    await service.updateEmployee(id, data);
  }

}