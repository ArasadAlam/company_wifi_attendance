import 'package:get/get.dart';

import '../../app/data/database/database_helper.dart';


class CompanyController extends GetxController {

  var employeeCount = 0.obs;
  var leaderCount = 0.obs;

  final db = DatabaseHelper.instance;

  @override
  void onInit() {
    super.onInit();
    loadCounts();
  }

  loadCounts() async {

    final database = await db.database;

    final emp = await database.query("employees");
    final leader = await database.query("leaders");

    employeeCount.value = emp.length;
    leaderCount.value = leader.length;
  }
}