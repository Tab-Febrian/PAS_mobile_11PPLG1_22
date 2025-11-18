import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}