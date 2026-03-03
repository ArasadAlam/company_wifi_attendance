import 'package:flutter/material.dart';
import '../../app/data/database/database_helper.dart';

class LeaderListView extends StatefulWidget {
  const LeaderListView({super.key});

  @override
  State<LeaderListView> createState() => _LeaderListViewState();
}

class _LeaderListViewState extends State<LeaderListView> {

  List<Map<String, dynamic>> leaders = [];

  Future<void> getLeaders() async {

    final db = await DatabaseHelper.instance.database;

    leaders = await db.query("leaders",orderBy: "id DESC");

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getLeaders();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Leader Attendance List"),
      ),

      body: leaders.isEmpty
          ? const Center(child: Text("No Attendance Found"))
          : ListView.builder(

        itemCount: leaders.length,

        itemBuilder: (context,index){

          final leader = leaders[index];

          return Card(

            margin: const EdgeInsets.all(10),

            child: Padding(

              padding: const EdgeInsets.all(12),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    "Name : ${leader["name"]}",
                    style: const TextStyle(fontSize:18,fontWeight: FontWeight.bold),
                  ),

                  Text("Department : ${leader["department"]}"),

                  Text("Date : ${leader["date"]}"),

                  Text("Check In : ${leader["checkIn"]}"),

                  Text("Check Out : ${leader["checkOut"]}"),

                  Text("Status : ${leader["status"]}"),

                  Text("Latitude : ${leader["latitude"]}"),

                  Text("Longitude : ${leader["longitude"]}"),

                ],

              ),

            ),

          );

        },

      ),

    );

  }

}