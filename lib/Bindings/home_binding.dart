import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/favorite_controller.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/home_controller.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/list_controller.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/login_api_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginApiController>(() => LoginApiController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<FavoriteController>(() => FavoriteController());
    Get.lazyPut<ListController>(() => ListController());
  }
}