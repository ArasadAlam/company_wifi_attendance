import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseEmployeeService {

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final String collection = "employees";

  /// ADD EMPLOYEE
  Future<void> addEmployee(Map<String, dynamic> data) async {
    await _firestore.collection(collection).add(data);
  }

  /// UPDATE EMPLOYEE
  Future<void> updateEmployee(String id, Map<String, dynamic> data) async {
    await _firestore
        .collection(collection)
        .doc(id)
        .update(data);
  }

  /// DELETE EMPLOYEE
  Future<void> deleteEmployee(String id) async {
    await _firestore
        .collection(collection)
        .doc(id)
        .delete();
  }

  /// GET EMPLOYEES
  Stream<QuerySnapshot<Map<String, dynamic>>> getEmployees() {
    return _firestore
        .collection(collection)
        .orderBy("name")
        .snapshots();
  }
}