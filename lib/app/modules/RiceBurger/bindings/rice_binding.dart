import 'package:get/get.dart';
import 'package:project_mobile/app/modules/Onion/controllers/onion_controller.dart';

import '../controllers/rice_controller.dart';


class RiceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RiceController>(() => RiceController());
  }
}
