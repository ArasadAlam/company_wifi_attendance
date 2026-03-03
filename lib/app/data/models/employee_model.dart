import 'dart:convert';

class Employee {
  String name;
  String email;
  String phone;
  String address;
  String designation;
  String department;
  String salary;
  String joiningDate;
  String gender;
  String city;
  String state;
  String country;

  Employee({
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.designation,
    required this.department,
    required this.salary,
    required this.joiningDate,
    required this.gender,
    required this.city,
    required this.state,
    required this.country,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'designation': designation,
      'department': department,
      'salary': salary,
      'joiningDate': joiningDate,
      'gender': gender,
      'city': city,
      'state': state,
      'country': country,
    };
  }

  factory Employee.fromMap(Map<String, dynamic> map) {
    return Employee(
      name: map['name'],
      email: map['email'],
      phone: map['phone'],
      address: map['address'],
      designation: map['designation'],
      department: map['department'],
      salary: map['salary'],
      joiningDate: map['joiningDate'],
      gender: map['gender'],
      city: map['city'],
      state: map['state'],
      country: map['country'],
    );
  }

  String toJson() => json.encode(toMap());

  factory Employee.fromJson(String source) =>
      Employee.fromMap(json.decode(source));
}