import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/favorite_controller.dart';

class FavoriteBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FavoriteController>(() => FavoriteController());
  }
}
