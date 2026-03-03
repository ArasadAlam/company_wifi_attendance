import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app/data/models/employee_model.dart';


class EmployeeList extends StatefulWidget {
  @override
  _EmployeeListState createState() => _EmployeeListState();
}

class _EmployeeListState extends State<EmployeeList> {

  List<Employee> employees = [];

  Future loadEmployees() async {

    final prefs = await SharedPreferences.getInstance();

    List<String>? data = prefs.getStringList("employees");

    if (data != null) {
      employees = data.map((e) => Employee.fromJson(e)).toList();
    }

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadEmployees();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Employee List")),

      body: ListView.builder(
        itemCount: employees.length,
        itemBuilder: (context, index) {

          final emp = employees[index];

          return Card(
            child: ListTile(
              title: Text(emp.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Email: ${emp.email}"),
                  Text("Phone: ${emp.phone}"),
                  Text("Department: ${emp.department}"),
                  Text("Salary: ${emp.salary}"),
                  Text("City: ${emp.city}"),
                  Text("Country: ${emp.country}"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}