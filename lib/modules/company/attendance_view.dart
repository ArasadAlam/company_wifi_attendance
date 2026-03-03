import 'package:flutter/material.dart';

import '../../app/data/database/database_helper.dart';


class AttendanceView extends StatefulWidget {
  @override
  State<AttendanceView> createState() => _AttendanceViewState();
}

class _AttendanceViewState extends State<AttendanceView> {

  List employees = [];

  getEmployees() async {

    final db = await DatabaseHelper.instance.database;

    employees = await db.query("employees");

    setState(() {});
  }

  markAttendance(int id,String status) async {

    final db = await DatabaseHelper.instance.database;

    await db.insert("attendance", {
      "employeeId": id,
      "date": DateTime.now().toString(),
      "status": status
    });
  }

  @override
  void initState() {
    super.initState();
    getEmployees();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Attendance")),

      body: ListView.builder(
        itemCount: employees.length,
        itemBuilder: (context,index){

          final emp = employees[index];

          return Card(
            child: ListTile(
              title: Text(emp["name"]),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [

                  IconButton(
                    icon: const Icon(Icons.check,color: Colors.green),
                    onPressed: (){
                      markAttendance(emp["id"],"Present");
                    },
                  ),

                  IconButton(
                    icon: const Icon(Icons.close,color: Colors.red),
                    onPressed: (){
                      markAttendance(emp["id"],"Absent");
                    },
                  )

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}