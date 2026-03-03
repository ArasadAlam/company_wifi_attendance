import 'package:flutter/material.dart';
import '../../app/data/database/database_helper.dart';

class CreateEmployeeView extends StatefulWidget {
  const CreateEmployeeView({Key? key}) : super(key: key);

  @override
  State<CreateEmployeeView> createState() => _CreateEmployeeViewState();
}

class _CreateEmployeeViewState extends State<CreateEmployeeView> {

  final _formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();
  final position = TextEditingController();
  final employeeId = TextEditingController();
  final salary = TextEditingController();
  final address = TextEditingController();

  String? department;
  String? gender;
  DateTime? joiningDate;

  insertEmployee() async {

    if(!_formKey.currentState!.validate()){
      return;
    }

    final db = await DatabaseHelper.instance.database;

    await db.insert("employees", {

      "name": name.text,
      "employeeId": employeeId.text,
      "phone": phone.text,
      "email": email.text,
      "position": position.text,
      "department": department,
      "gender": gender,
      "salary": salary.text,
      "address": address.text,
      "joiningDate": joiningDate.toString()

    });

    Navigator.pop(context,true);
  }

  pickDate() async {

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if(picked != null){
      setState(() {
        joiningDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Create Employee"),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Form(

          key: _formKey,

          child: Column(

            children: [

              TextFormField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: "Employee Name",
                  border: OutlineInputBorder(),
                ),
                validator: (v)=> v!.isEmpty ? "Enter Name" : null,
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: employeeId,
                decoration: const InputDecoration(
                  labelText: "Employee ID",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: phone,
                decoration: const InputDecoration(
                  labelText: "Phone",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: email,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: position,
                decoration: const InputDecoration(
                  labelText: "Position",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height:15),

              DropdownButtonFormField<String>(
                value: department,
                decoration: const InputDecoration(
                  labelText: "Department",
                  border: OutlineInputBorder(),
                ),
                items: const [

                  DropdownMenuItem(value: "HR", child: Text("HR")),
                  DropdownMenuItem(value: "IT", child: Text("IT")),
                  DropdownMenuItem(value: "Sales", child: Text("Sales")),
                  DropdownMenuItem(value: "Marketing", child: Text("Marketing")),

                ],
                onChanged: (v){
                  setState(() {
                    department = v;
                  });
                },
              ),

              const SizedBox(height:15),

              DropdownButtonFormField<String>(
                value: gender,
                decoration: const InputDecoration(
                  labelText: "Gender",
                  border: OutlineInputBorder(),
                ),
                items: const [

                  DropdownMenuItem(value: "Male", child: Text("Male")),
                  DropdownMenuItem(value: "Female", child: Text("Female")),
                  DropdownMenuItem(value: "Other", child: Text("Other")),

                ],
                onChanged: (v){
                  setState(() {
                    gender = v;
                  });
                },
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: salary,
                decoration: const InputDecoration(
                  labelText: "Salary",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: address,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Address",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height:15),

              InkWell(
                onTap: pickDate,
                child: InputDecorator(

                  decoration: const InputDecoration(
                    labelText: "Joining Date",
                    border: OutlineInputBorder(),
                  ),

                  child: Text(
                    joiningDate == null
                        ? "Select Date"
                        : joiningDate.toString().split(" ")[0],
                  ),
                ),
              ),

              const SizedBox(height:20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: insertEmployee,
                  child: const Text("Save Employee"),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}