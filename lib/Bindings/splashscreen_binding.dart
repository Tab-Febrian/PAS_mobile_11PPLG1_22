import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/splashscreen_controller.dart';

class SplashScreenBinding extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut <SplashScreenController>(() => SplashScreenController());
  }
}