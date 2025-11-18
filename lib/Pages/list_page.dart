import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/list_controller.dart';
import 'package:pas_mobile_11pplg1_22/Models/fakestore_model.dart';

class ListPage extends StatelessWidget {
  ListPage({super.key});
  final controller = Get.find<ListController>() ;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Store List",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Container(
        margin: EdgeInsets.all(10),
        child: Obx(() {
          if (controller.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          }
          return RefreshIndicator(
            onRefresh: () {
              return controller.fetchFakeStore();
            },
            child: ListView.builder(
              itemCount: controller.standing.length,
              itemBuilder: (context, index) {
                final store = controller.standing[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(store.image),
                    ),
                    subtitle: Text(
                      categoryValues.reverse[store.category] ?? '',
                    ),
                    title: Text(store.title.toString()),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('\$${store.price.toStringAsFixed(2)}'),
                        IconButton(
                          icon: const Icon(Icons.bookmark_add_outlined),
                          onPressed: () {
                            controller.addProductToFavorite(store);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}
