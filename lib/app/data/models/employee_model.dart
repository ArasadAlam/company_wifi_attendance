import 'dart:convert';

class EmployeeModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String designation;
  final String department;
  final String salary;
  final String joiningDate;
  final String gender;
  final String city;
  final String state;
  final String country;
  final String image;

  EmployeeModel({
    required this.id,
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
    required this.image,
  });

  /// Convert Object → Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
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
      'image': image,
    };
  }

  /// Convert Map → Object
  factory EmployeeModel.fromMap(Map<String, dynamic> map) {
    return EmployeeModel(
      id: map['id'] ?? 0,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
      designation: map['designation'] ?? '',
      department: map['department'] ?? '',
      salary: map['salary'] ?? '',
      joiningDate: map['joiningDate'] ?? '',
      gender: map['gender'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      country: map['country'] ?? '',
      image: map['image'] ?? '',
    );
  }

  /// Convert Object → JSON
  String toJson() => json.encode(toMap());

  /// Convert JSON → Object
  factory EmployeeModel.fromJson(String source) =>
      EmployeeModel.fromMap(json.decode(source));

  /// CopyWith (clean architecture ke liye useful)
  EmployeeModel copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? designation,
    String? department,
    String? salary,
    String? joiningDate,
    String? gender,
    String? city,
    String? state,
    String? country,
    String? image,
  }) {
    return EmployeeModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      designation: designation ?? this.designation,
      department: department ?? this.department,
      salary: salary ?? this.salary,
      joiningDate: joiningDate ?? this.joiningDate,
      gender: gender ?? this.gender,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      image: image ?? this.image,
    );
  }
}