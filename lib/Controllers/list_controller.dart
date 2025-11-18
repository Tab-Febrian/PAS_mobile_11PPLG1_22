import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Models/fakestore_model.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/favorite_controller.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:pas_mobile_11pplg1_22/Database/db_helper.dart';

class ListController extends GetxController {
  var isLoading = false.obs;
  var standing = <FakeStore>[].obs;
  final dbHelper = DBHelper();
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

  Future<void> addProductToFavorite(FakeStore store) async {
    final id = await dbHelper.insertStore(store);
    if (id != -1) {
      Get.snackbar('Success', '${store.title} added to favorites!');
      if (Get.isRegistered<FavoriteController>()) {
        // Jika ada, panggil fetchFavorites untuk memuat ulang data
        Get.find<FavoriteController>().fetchFavorites();
      }
    } else {
      Get.snackbar('Info', '${store.title} is already in favorites.');
    }
  }
}