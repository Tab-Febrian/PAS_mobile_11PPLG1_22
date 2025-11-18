import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Models/fakestore_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ListController extends GetxController {
  var isLoading = false.obs;
  var standing = <FakeStore>[].obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchFakeStore();
  }
  
  fetchFakeStore() async {
    const url = 'https://fakestoreapi.com/products';
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse(url));
      print("status code: ${response.statusCode}");
      print("json result: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List standingData = data is List ? data : List.from(data);
        print('[DEBUG] items found: ${standingData.length}');
        standing.assignAll(standingData.map((e) => FakeStore.fromJson(Map<String, dynamic>.from(e))).toList());
      } else {
        Get.snackbar('Error', 'Failed to load Fake Store data');
      }
    } catch (e) {
      Get.snackbar('Error', 'An error occurred: $e');
  }
  isLoading.value = false;
  }
}