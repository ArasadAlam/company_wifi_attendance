class Attendance {

  int? id;
  int employeeId;
  String date;
  String status;

  Attendance({
    this.id,
    required this.employeeId,
    required this.date,
    required this.status
  });

  Map<String, dynamic> toMap() {

    return {
      "id": id,
      "employeeId": employeeId,
      "date": date,
      "status": status
    };
  }

  factory Attendance.fromMap(Map<String, dynamic> map) {

    return Attendance(
      id: map["id"],
      employeeId: map["employeeId"],
      date: map["date"],
      status: map["status"],
    );
  }
}