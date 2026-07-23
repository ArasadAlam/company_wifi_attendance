import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:google_fonts/google_fonts.dart';

import 'firebase_employee_service.dart';

class CreateEmployeeView extends StatefulWidget {

  final Map<String,dynamic>? employeeData;
  final String? docId;

  const CreateEmployeeView({
    Key? key,
    this.employeeData,
    this.docId
  }) : super(key: key);

  @override
  State<CreateEmployeeView> createState() => _CreateEmployeeViewState();
}

class _CreateEmployeeViewState extends State<CreateEmployeeView> {

  final _formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final employeeId = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();
  final position = TextEditingController();
  final salary = TextEditingController();
  final address = TextEditingController();
  final experience = TextEditingController();
  final emergencyContact = TextEditingController();
  final bankAccount = TextEditingController();
  final ifsc = TextEditingController();
  final aadhar = TextEditingController();
  final pan = TextEditingController();
  final notes = TextEditingController();

  String? department;
  String? gender;
  String? employmentType;
  String? status;

  DateTime? joiningDate;
  DateTime? dob;

  File? imageFile;

  final List<String> departments = [
    "HR","IT","Sales","Marketing","Finance","Admin","Support"
  ];

  @override
  void initState() {
    super.initState();

    if(widget.employeeData != null){
      loadEmployeeData();
    }else{
      generateEmployeeId();
    }
  }

  /// LOAD DATA FOR EDIT
  void loadEmployeeData(){

    final data = widget.employeeData!;

    name.text = data["name"] ?? "";
    employeeId.text = data["employeeId"] ?? "";
    phone.text = data["phone"] ?? "";
    email.text = data["email"] ?? "";
    position.text = data["position"] ?? "";
    salary.text = data["salary"] ?? "";
    address.text = data["address"] ?? "";
    experience.text = data["experience"] ?? "";
    emergencyContact.text = data["emergencyContact"] ?? "";
    bankAccount.text = data["bankAccount"] ?? "";
    ifsc.text = data["ifsc"] ?? "";
    aadhar.text = data["aadhar"] ?? "";
    pan.text = data["pan"] ?? "";
    notes.text = data["notes"] ?? "";

    department = data["department"];
    gender = data["gender"];
    employmentType = data["employmentType"];
    status = data["status"];

    if(data["joiningDate"] != null){
      joiningDate = DateTime.parse(data["joiningDate"]);
    }

    if(data["dob"] != null){
      dob = DateTime.parse(data["dob"]);
    }

    if(data["image"] != null){
      imageFile = File(data["image"]);
    }
  }

  /// GENERATE ID
  void generateEmployeeId() {
    final random = Random();
    employeeId.text = "EMP${1000 + random.nextInt(9000)}";
  }

  /// PICK IMAGE
  Future<void> pickImage() async {

    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
      });
    }
  }

  /// DATE PICKER
  Future<void> pickDate(bool isJoining) async {

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1960),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        if (isJoining) {
          joiningDate = picked;
        } else {
          dob = picked;
        }
      });
    }
  }

  /// SAVE OR UPDATE
  Future<void> saveEmployee() async {

    if (!_formKey.currentState!.validate()) return;

    Map<String,dynamic> data = {

      "name": name.text,
      "employeeId": employeeId.text,
      "phone": phone.text,
      "email": email.text,
      "position": position.text,
      "department": department,
      "gender": gender,
      "salary": salary.text,
      "experience": experience.text,
      "employmentType": employmentType,
      "status": status,
      "joiningDate": joiningDate?.toString(),
      "dob": dob?.toString(),
      "address": address.text,
      "emergencyContact": emergencyContact.text,
      "bankAccount": bankAccount.text,
      "ifsc": ifsc.text,
      "aadhar": aadhar.text,
      "pan": pan.text,
      "notes": notes.text,
      "image": imageFile?.path
    };

    if(widget.docId == null){

      await FirebaseEmployeeService().addEmployee(data);

      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Employee Created")));

    }else{

      await FirebaseEmployeeService().updateEmployee(widget.docId!, data);

      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Employee Updated")));
    }

    Navigator.pop(context);
  }

  /// PREMIUM FIELD
  Widget premiumField(TextEditingController c, String label, IconData icon,
      {TextInputType type = TextInputType.text, int maxLines = 1}) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextFormField(
        controller: c,
        keyboardType: type,
        maxLines: maxLines,
        validator: (v){
          if(v == null || v.isEmpty){
            return "Enter $label";
          }
          return null;
        },
        style: GoogleFonts.poppins(),
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  /// SECTION CARD
  Widget section(String title, List<Widget> children) {

    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 20,
            offset: const Offset(0,10),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(title,
              style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600)),

          const SizedBox(height:18),

          ...children
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xfff4f6fb),

      appBar: AppBar(
        title: Text(
          widget.docId == null
              ? "Create Employee"
              : "Edit Employee",
          style: GoogleFonts.poppins(),
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Form(

          key: _formKey,

          child: Column(
            children: [

              /// PROFILE IMAGE
              Stack(
                children: [

                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage:
                    imageFile != null ? FileImage(imageFile!) : null,
                    child: imageFile == null
                        ? const Icon(Icons.person,size:40)
                        : null,
                  ),

                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.edit,color: Colors.white),
                      ),
                    ),
                  )
                ],
              ),

              const SizedBox(height:30),

              section("Personal Information", [

                premiumField(name,"Employee Name",Icons.person),
                premiumField(employeeId,"Employee ID",Icons.badge),
                premiumField(phone,"Phone",Icons.phone),
                premiumField(email,"Email",Icons.email),

              ]),

              section("Job Information", [

                premiumField(position,"Position",Icons.work),

                DropdownSearch<String>(
                  items: (filter,_) => departments,
                  selectedItem: department,
                  popupProps: const PopupProps.menu(
                    showSearchBox: true,
                  ),
                  decoratorProps: const DropDownDecoratorProps(
                    decoration: InputDecoration(
                      labelText: "Department",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  onChanged: (v){
                    setState(() {
                      department = v;
                    });
                  },
                ),

                const SizedBox(height:18),

                premiumField(salary,"Salary",Icons.currency_rupee),
                premiumField(experience,"Experience",Icons.timeline),

              ]),

              section("Contact Information", [

                premiumField(address,"Address",Icons.home,maxLines:2),
                premiumField(emergencyContact,"Emergency Contact",Icons.phone),

              ]),

              section("Bank Details", [

                premiumField(bankAccount,"Bank Account",Icons.account_balance),
                premiumField(ifsc,"IFSC Code",Icons.confirmation_number),

              ]),

              section("Documents", [

                premiumField(aadhar,"Aadhar Number",Icons.credit_card),
                premiumField(pan,"PAN Number",Icons.badge),

              ]),

              section("Notes", [

                premiumField(notes,"Notes",Icons.notes,maxLines:3),

              ]),

              const SizedBox(height:30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(

                  onPressed: saveEmployee,

                  child: Text(
                    widget.docId == null
                        ? "Save Employee"
                        : "Update Employee",
                    style: GoogleFonts.poppins(fontSize:16),
                  ),
                ),
              ),

              const SizedBox(height:30)
            ],
          ),
        ),
      ),
    );
  }
}