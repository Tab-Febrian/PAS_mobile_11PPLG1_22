import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/favorite_controller.dart'; 

class FavoritePage extends StatelessWidget {
  FavoritePage({super.key});
  final controller = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Favorites",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Obx(
        () {
          if (controller.favoriteList.isEmpty) {
            return const Center(
              child: Text("No products added to favorites yet!"),
            );
          }
          return RefreshIndicator(
            onRefresh: () async => controller.fetchFavorites(),
            child: ListView.builder(
              itemCount: controller.favoriteList.length,
              itemBuilder: (context, index) {
                final store = controller.favoriteList[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(backgroundImage: NetworkImage(store.image)),
                    title: Text(store.title.toString()),
                    subtitle: Text(store.description, maxLines: 2, overflow: TextOverflow.ellipsis,),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        controller.deleteFavorite(store.id);
                      },
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}