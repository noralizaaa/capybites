import 'package:get/get.dart';
import 'package:project_mobile/app/modules/Onion/controllers/onion_controller.dart';

import '../controllers/coklat_controller.dart';


class CoklatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CoklatController>(() => CoklatController());
  }
}
