import 'package:get/get.dart';
import 'package:project_mobile/app/modules/Onion/controllers/onion_controller.dart';

import '../controllers/nugget_controller.dart';


class NuggetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NuggetController>(() => NuggetController());
  }
}
