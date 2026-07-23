class EmployeeModel {

  String name;
  String employeeId;
  String phone;
  String email;
  String position;
  String department;
  String gender;
  String salary;

  EmployeeModel({

    required this.name,
    required this.employeeId,
    required this.phone,
    required this.email,
    required this.position,
    required this.department,
    required this.gender,
    required this.salary,

  });

  Map<String, dynamic> toMap() {

    return {

      "name": name,
      "employeeId": employeeId,
      "phone": phone,
      "email": email,
      "position": position,
      "department": department,
      "gender": gender,
      "salary": salary,

    };
  }

  factory EmployeeModel.fromMap(Map<String, dynamic> map) {

    return EmployeeModel(

      name: map["name"],
      employeeId: map["employeeId"],
      phone: map["phone"],
      email: map["email"],
      position: map["position"],
      department: map["department"],
      gender: map["gender"],
      salary: map["salary"],

    );
  }
}