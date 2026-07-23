import 'package:flutter/material.dart';
import 'employee_database_helper.dart';

class EditEmployeeView extends StatefulWidget {

  final Map employee;

  const EditEmployeeView({Key? key, required this.employee}) : super(key: key);

  @override
  State<EditEmployeeView> createState() => _EditEmployeeViewState();
}

class _EditEmployeeViewState extends State<EditEmployeeView> {

  final _formKey = GlobalKey<FormState>();

  late TextEditingController name;
  late TextEditingController phone;
  late TextEditingController email;
  late TextEditingController position;
  late TextEditingController employeeId;
  late TextEditingController salary;
  late TextEditingController address;

  String? department;
  String? gender;

  @override
  void initState() {
    super.initState();

    name = TextEditingController(text: widget.employee["name"] ?? "");
    phone = TextEditingController(text: widget.employee["phone"] ?? "");
    email = TextEditingController(text: widget.employee["email"] ?? "");
    position = TextEditingController(text: widget.employee["position"] ?? "");
    employeeId = TextEditingController(text: widget.employee["employeeId"] ?? "");
    salary = TextEditingController(text: widget.employee["salary"] ?? "");
    address = TextEditingController(text: widget.employee["address"] ?? "");

    department = widget.employee["department"];
    gender = widget.employee["gender"];
  }

  /// UPDATE EMPLOYEE
  Future<void> updateEmployee() async {

    if(!_formKey.currentState!.validate()) return;

    await EmployeeDatabaseHelper.instance.updateEmployee(

      widget.employee["id"],

      {

        "name": name.text,
        "employeeId": employeeId.text,
        "phone": phone.text,
        "email": email.text,
        "position": position.text,
        "department": department,
        "gender": gender,
        "salary": salary.text,
        "address": address.text,

      },

    );

    Navigator.pop(context,true);
  }

  InputDecoration fieldDecoration(String label, IconData icon){

    return InputDecoration(

      labelText: label,
      prefixIcon: Icon(icon),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),

    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Edit Employee"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Form(

          key: _formKey,

          child: ListView(

            children: [

              TextFormField(
                controller: name,
                decoration: fieldDecoration("Name",Icons.person),
                validator: (v)=> v!.isEmpty ? "Enter Name" : null,
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: employeeId,
                decoration: fieldDecoration("Employee ID",Icons.badge),
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: phone,
                decoration: fieldDecoration("Phone",Icons.phone),
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: email,
                decoration: fieldDecoration("Email",Icons.email),
              ),

              const SizedBox(height:15),

              TextFormField(
                controller: position,
                decoration: fieldDecoration("Position",Icons.work),
              ),

              const SizedBox(height:15),

              DropdownButtonFormField<String>(

                value: department,

                decoration: fieldDecoration("Department",Icons.apartment),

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

                decoration: fieldDecoration("Gender",Icons.people),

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

              const SizedBox(height:25),

              ElevatedButton(

                onPressed: updateEmployee,

                child: const Text("Update Employee"),

              )

            ],
          ),

        ),

      ),

    );

  }
}