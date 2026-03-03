import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'attendance_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Attendance Tracker",
      home: DashboardPage(),
    );
  }
}


class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Attendance Tracker"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [

            /// Date Wise Attendance Card
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AttendanceView(),
                  ),
                );
              },
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.calendar_today, size: 40, color: Colors.blue),
                    SizedBox(height: 10),
                    Text(
                      "Date Wise Attendance",
                      textAlign: TextAlign.center,
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////
/// DATE WISE ATTENDANCE PAGE
////////////////////////////////////////////////////////

class DateWiseAttendancePage extends StatefulWidget {
  @override
  _DateWiseAttendancePageState createState() =>
      _DateWiseAttendancePageState();
}

class _DateWiseAttendancePageState extends State<DateWiseAttendancePage> {

  DateTime selectedDate = DateTime.now();

  List attendanceList = [
    {
      "name": "Rahim Ahmed",
      "checkin": "09:05 AM",
      "checkout": "06:00 PM",
      "status": "Present"
    },
    {
      "name": "Salman Khan",
      "checkin": "-",
      "checkout": "-",
      "status": "Absent"
    }
  ];

  /// Date Picker
  Future pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  /// Status Color
  Color getStatusColor(String status) {
    if (status == "Present") return Colors.green;
    if (status == "Absent") return Colors.red;
    if (status == "Late") return Colors.orange;
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Date Wise Attendance"),
      ),

      body: Column(
        children: [

          /// Date Picker
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [

                Expanded(
                  child: Text(
                    DateFormat('dd MMM yyyy').format(selectedDate),
                    style: TextStyle(fontSize: 16),
                  ),
                ),

                ElevatedButton(
                  onPressed: pickDate,
                  child: Text("Select Date"),
                )

              ],
            ),
          ),

          /// Summary Card
          Card(
            margin: EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: const [
                  Text("Total Employees: 25"),
                  Text("Present: 20"),
                  Text("Absent: 3"),
                  Text("Late: 2"),
                ],
              ),
            ),
          ),

          /// Attendance List
          Expanded(
            child: ListView.builder(
              itemCount: attendanceList.length,
              itemBuilder: (context, index) {

                var item = attendanceList[index];

                return Card(
                  margin: EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Icon(Icons.person),
                    title: Text(item["name"]),
                    subtitle: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text("Check In : ${item["checkin"]}"),
                        Text("Check Out : ${item["checkout"]}"),
                      ],
                    ),
                    trailing: Text(
                      item["status"],
                      style: TextStyle(
                        color:
                        getStatusColor(item["status"]),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          )

        ],
      ),
    );
  }
}