// File: lib/Controllers/favorite_controller.dart
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Models/fakestore_model.dart';
import 'package:pas_mobile_11pplg1_22/Database/db_helper.dart';

class FavoriteController extends GetxController {
  var favoriteList = <FakeStore>[].obs;
  final dbHelper = DBHelper();

  @override
  void onInit() {
    super.onInit();
    fetchFavorites();
  }

  void fetchFavorites() async {
    final stores = await dbHelper.getStore();
    favoriteList.value = stores;
  }

  void deleteFavorite(int id) async {
    await dbHelper.deleteStore(id);
    Get.snackbar('Deleted', 'Product removed from favorites.');
    fetchFavorites();
  }
}