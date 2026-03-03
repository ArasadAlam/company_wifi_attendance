import 'package:flutter/material.dart';
import '../../app/data/database/database_helper.dart';

class EmployeeListView extends StatefulWidget {
  @override
  State<EmployeeListView> createState() => _EmployeeListViewState();
}

class _EmployeeListViewState extends State<EmployeeListView> {

  List employees = [];

  getEmployees() async {

    final db = await DatabaseHelper.instance.database;

    employees = await db.query("employees");

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getEmployees();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Employee List"),
      ),

      body: ListView.builder(

        itemCount: employees.length,

        itemBuilder: (context,index){

          final emp = employees[index];

          return Card(

            margin: const EdgeInsets.all(10),

            child: Padding(

              padding: const EdgeInsets.all(12),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text("Name : ${emp["name"]}"),

                  Text("Employee ID : ${emp["employeeId"]}"),

                  Text("Phone : ${emp["phone"]}"),

                  Text("Email : ${emp["email"]}"),

                  Text("Position : ${emp["position"]}"),

                  Text("Department : ${emp["department"]}"),

                  Text("Gender : ${emp["gender"]}"),

                  Text("Salary : ${emp["salary"]}"),

                  Text("Address : ${emp["address"]}"),

                  Text("Joining Date : ${emp["joiningDate"]}"),

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}