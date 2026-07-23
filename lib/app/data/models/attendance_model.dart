import 'dart:convert';

class AttendanceModel {
  final int? id;
  final int employeeId;
  final String name;
  final String date;
  final String checkIn;
  final String checkOut;
  final String location;
  final String imagePath;
  final String status;

  const AttendanceModel({
    this.id,
    required this.employeeId,
    required this.name,
    required this.date,
    required this.checkIn,
    required this.checkOut,
    required this.location,
    required this.imagePath,
    required this.status,
  });

  /// Object → Map
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "employeeId": employeeId,
      "name": name,
      "date": date,
      "checkIn": checkIn,
      "checkOut": checkOut,
      "location": location,
      "imagePath": imagePath,
      "status": status,
    };
  }

  /// Map → Object
  factory AttendanceModel.fromMap(Map<String, dynamic> map) {
    return AttendanceModel(
      id: map["id"],
      employeeId: map["employeeId"] ?? 0,
      name: map["name"] ?? "",
      date: map["date"] ?? "",
      checkIn: map["checkIn"] ?? "",
      checkOut: map["checkOut"] ?? "",
      location: map["location"] ?? "",
      imagePath: map["imagePath"] ?? "",
      status: map["status"] ?? "",
    );
  }

  /// Object → JSON String
  String toJson() => jsonEncode(toMap());

  /// JSON String → Object
  factory AttendanceModel.fromJson(String source) =>
      AttendanceModel.fromMap(jsonDecode(source));

  /// copyWith (State management friendly - GetX, Provider, etc.)
  AttendanceModel copyWith({
    int? id,
    int? employeeId,
    String? name,
    String? date,
    String? checkIn,
    String? checkOut,
    String? location,
    String? imagePath,
    String? status,
  }) {
    return AttendanceModel(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      name: name ?? this.name,
      date: date ?? this.date,
      checkIn: checkIn ?? this.checkIn,
      checkOut: checkOut ?? this.checkOut,
      location: location ?? this.location,
      imagePath: imagePath ?? this.imagePath,
      status: status ?? this.status,
    );
  }

  @override
  String toString() {
    return '''
AttendanceModel(
  id: $id,
  employeeId: $employeeId,
  name: $name,
  date: $date,
  checkIn: $checkIn,
  checkOut: $checkOut,
  location: $location,
  imagePath: $imagePath,
  status: $status
)
''';
  }
}