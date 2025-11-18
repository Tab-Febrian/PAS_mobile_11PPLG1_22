import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/list_controller.dart';

class ListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ListController>(() => ListController());
  }}