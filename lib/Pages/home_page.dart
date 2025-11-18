import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/home_controller.dart';
import 'package:pas_mobile_11pplg1_22/Pages/profile_page.dart';
import 'package:pas_mobile_11pplg1_22/Pages/favorite_page.dart';
import 'package:pas_mobile_11pplg1_22/Pages/list_page.dart';

class HomePage extends StatelessWidget {
  final homeController = Get.find<HomeController>();

  final List<Widget> pages = [
    ListPage(),
    FavoritePage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: pages[homeController.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: homeController.currentIndex.value,
          onTap: homeController.changePage,
          selectedItemColor: Colors.teal, 
          unselectedItemColor: Colors.grey, 
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          elevation: 8,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.list),
              label: 'List',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favorite',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}