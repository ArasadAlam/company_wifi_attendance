import '../data/models/employee_model.dart';
import '../data/models/attendance_model.dart';
import '../data/models/geo_report_model.dart';

class DataService {

  /// EMPLOYEE LIST
  static List<EmployeeModel> employees = [

    EmployeeModel(
      id: 1,
      name: "Amit Kumar",
      email: "amit@gmail.com",
      phone: "9876543210",
      address: "Noida Sector 62",
      designation: "Developer",
      department: "IT",
      salary: "50000",
      joiningDate: "2024-01-15",
      gender: "Male",
      city: "Noida",
      state: "UP",
      country: "India",
      image: "",
    ),

    EmployeeModel(
      id: 2,
      name: "Rahul Sharma",
      email: "rahul@gmail.com",
      phone: "9876543211",
      address: "Delhi",
      designation: "HR Manager",
      department: "HR",
      salary: "45000",
      joiningDate: "2024-02-10",
      gender: "Male",
      city: "Delhi",
      state: "Delhi",
      country: "India",
      image: "",
    ),
  ];

  /// ATTENDANCE LIST
  static List<AttendanceModel> attendance = [

    AttendanceModel(
      id: 1,
      employeeId: 1,
      name: "Amit Kumar",          // ✅ required
      date: "2026-03-05",
      checkIn: "09:00:00",         // ✅ required
      checkOut: "18:00:00",        // ✅ required
      location: "Noida Office",    // ✅ required
      imagePath: "",               // ✅ required (dummy empty for now)
      status: "Present",
    ),

    AttendanceModel(
      id: 2,
      employeeId: 2,
      name: "Rahul Sharma",        // ✅ required
      date: "2026-03-05",
      checkIn: "09:30:00",         // ✅ required
      checkOut: "18:00:00",        // ✅ required
      location: "Delhi Office",    // ✅ required
      imagePath: "",               // ✅ required (dummy empty)
      status: "Absent",
    ),
  ];

  /// GEO REPORT
  static List<GeoReportModel> geoReports = [

    GeoReportModel(
      employee: "Amit Kumar",
      location: "Noida Office",
      time: "09:20 AM",
    ),
  ];
}