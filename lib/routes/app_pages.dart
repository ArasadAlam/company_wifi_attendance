import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../modules/company/create_employee_view.dart';
import '../modules/company/employee_list_view.dart';


import '../modules/leader/dashboard_binding.dart';
import '../modules/leader/dashboard_view.dart';
import '../modules/leader/date_attendance/date_attendance_binding.dart';
import '../modules/leader/date_attendance/date_attendance_view.dart';
import '../modules/leader/employee list/employee_list_binding.dart';
import '../modules/leader/employee list/employee_list_view.dart' hide EmployeeListView;
import '../modules/leader/employee_attendance/employee_attendance_binding.dart';
import '../modules/leader/employee_attendance/employee_attendance_view.dart';
import '../modules/leader/geo_report/geo_report_binding.dart';
import '../modules/leader/geo_report/geo_report_view.dart';


import '../modules/leader/support/support_binding.dart';
import '../modules/leader/support/support_controller.dart';
import '../modules/leader/support/support_view.dart';
/// LOGIN
import '../modules/login/login_view.dart';
import '../modules/login/login_binding.dart';
import '../modules/master/employee_list_view.dart';
/// MASTER
import '../modules/master/master_view.dart';
import '../modules/master/master_viewmodel.dart';
/// COMPANY
import '../modules/company/company_view.dart';
import '../modules/company/company_binding.dart';
import '../modules/company/company_leader_attendance_view.dart';





import '../routes/app_routes.dart';

class AppPages {

  static const INITIAL = AppRoutes.LOGIN;

  static final List<GetPage> routes = [

    /// LOGIN
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),

    /// MASTER
    GetPage(
      name: AppRoutes.MASTER,
      page: () => MasterView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MasterViewModel());
      }),
    ),

    /// MASTER EMPLOYEE LIST
    GetPage(
      name: AppRoutes.EMPLOYEE_LIST1,
      page: () => MasterEmployeeListView(),
    ),

    /// COMPANY
    GetPage(
      name: AppRoutes.COMPANY,
      page: () => const CompanyView(),
      binding: CompanyAttendanceBinding(),
    ),

    /// COMPANY EMPLOYEE LIST
    // GetPage(
    //   name: AppRoutes.EMPLOYEE_LIST,
    //   page: () => CompanyEmployeeListView(),
    // ),

    /// COMPANY LEADER ATTENDANCE
    GetPage(
      name: AppRoutes.COMPANY_LEADER_ATTENDANCE,
      page: () => CompanyLeaderAttendanceView(),
    ),

    /// COMPANY ATTENDANCE
    // GetPage(
    //   name: AppRoutes.ATTENDANCE,
    //   page: () => AttendanceView(),
    // ),

    /// EMPLOYEE



    /// Leader


    GetPage(
      name: AppRoutes.DASHBOARD,
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),

    // GetPage(
    //   name: AppRoutes.EMPLOYEE1_LIST,
    //   page: () => EmployeeListView(),
    //   binding: EmployeeListBinding(),
    // ),

    GetPage(
      name: AppRoutes.EMPLOYEE_ATTENDANCE,
      page: () => EmployeeAttendanceView(),
      binding: EmployeeAttendanceBinding(),
    ),

    GetPage(
      name: AppRoutes.DATE_ATTENDANCE,
      page: () => DateWiseAttendanceView(),
      binding: DateAttendanceBinding(),
    ),

    GetPage(
      name: AppRoutes.GEO_REPORT,
      page: () => GeoReportView(),
      binding: GeoReportBinding(),
    ),

    GetPage(
      name: AppRoutes.SUPPORT,
      page: () => SupportView(),
      binding: SupportBinding(),
    ),








  ];
}