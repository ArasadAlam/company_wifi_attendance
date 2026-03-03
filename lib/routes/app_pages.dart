import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/company/company_binding.dart';
import '../modules/company/company_view.dart';
import '../modules/employee/employee_binding.dart';
import '../modules/employee/employee_view.dart';
import '../modules/employee_profile/employee_profile_binding.dart';
import '../modules/employee_profile/employee_profile_view.dart';
import '../modules/leader/leader_binding.dart';
import '../modules/leader/leader_view.dart';
import '../modules/login/login_binding.dart';
import '../modules/login/login_view.dart';
import '../modules/master/master_view.dart';
import '../modules/master/master_viewmodel.dart';
import 'app_routes.dart';

class AppPages {

  static const INITIAL = AppRoutes.LOGIN;
  static final List<GetPage> routes = [

    GetPage(
      name: AppRoutes.MASTER,
      page: () => const MasterView(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => MasterViewModel());
      }),
    ),

    GetPage(
      name: AppRoutes.CREATE_EMPLOYEE,
      page: () => const Scaffold(
        body: Center(child: Text("Create Employee Page")),
      ),
    ),

    GetPage(
      name: AppRoutes.EMPLOYEE_LIST,
      page: () => const Scaffold(
        body: Center(child: Text("Employee List Page")),
      ),
    ),

    GetPage(
      name: AppRoutes.COMPANY,
      page: () => const CompanyView(),
      binding: CompanyBinding(),
    ),

    GetPage(
      name: AppRoutes.LEADER,
      page: () => const LeaderView(),
      binding: LeaderBinding(),
    ),

    GetPage(
      name: AppRoutes.EMPLOYEE,
      page: () => const EmployeeView(),
      binding: EmployeeBinding(),
    ),

    GetPage(
      name: AppRoutes.EMPLOYEE_PROFILE,
      page: () => const EmployeeProfileView(),
      binding: EmployeeProfileBinding(),
    ),

    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
  ];
}