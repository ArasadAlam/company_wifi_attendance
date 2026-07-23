import 'package:get/get.dart';
import 'master_viewmodel.dart';

class MasterBinding extends Bindings {

  @override
  void dependencies() {

    Get.lazyPut<MasterViewModel>(
          () => MasterViewModel(),
    );

  }
}