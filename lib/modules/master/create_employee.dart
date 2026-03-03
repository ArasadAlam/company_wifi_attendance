import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../../app/data/models/employee_model.dart';


class CreateEmployee extends StatefulWidget {
  @override
  _CreateEmployeeState createState() => _CreateEmployeeState();
}

class _CreateEmployeeState extends State<CreateEmployee> {

  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();
  final designation = TextEditingController();
  final department = TextEditingController();
  final salary = TextEditingController();
  final joiningDate = TextEditingController();
  final gender = TextEditingController();
  final city = TextEditingController();
  final state = TextEditingController();
  final country = TextEditingController();

  Future saveEmployee() async {

    final prefs = await SharedPreferences.getInstance();

    List<String> employeeList =
        prefs.getStringList("employees") ?? [];

    Employee employee = Employee(
      name: name.text,
      email: email.text,
      phone: phone.text,
      address: address.text,
      designation: designation.text,
      department: department.text,
      salary: salary.text,
      joiningDate: joiningDate.text,
      gender: gender.text,
      city: city.text,
      state: state.text,
      country: country.text,
    );

    employeeList.add(employee.toJson());

    await prefs.setStringList("employees", employeeList);

    Navigator.pop(context);
  }

  Widget field(String hint, TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: hint,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Create Employee")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [

            field("Name", name),
            field("Email", email),
            field("Phone", phone),
            field("Address", address),
            field("Designation", designation),
            field("Department", department),
            field("Salary", salary),
            field("Joining Date", joiningDate),
            field("Gender", gender),
            field("City", city),
            field("State", state),
            field("Country", country),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveEmployee,
              child: Text("Save Employee"),
            )
          ],
        ),
      ),
    );
  }
}