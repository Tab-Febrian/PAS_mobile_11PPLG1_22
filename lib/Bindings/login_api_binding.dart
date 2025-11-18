import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/login_api_controller.dart';

class LoginApiBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginApiController>(() => LoginApiController());
  }
}
