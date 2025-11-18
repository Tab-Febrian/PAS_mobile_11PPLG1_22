import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_button.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_dialog.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/login_api_controller.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_text.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final controller = Get.find<LoginApiController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Profile",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Obx(() => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(  
                  'assets/profile_icon.png',
                  width: 120,
                  height: 120,
                ),
                ReusableText(text: "Username: ${controller.name.value}", style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                ReusableText(text: "Email: ${controller.email.value}", style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                Container(
                  margin: const EdgeInsets.all(16),
                  child: ReusableButton(
                    text: "Logout",
                    color: const Color.fromARGB(255, 255, 68, 68),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return ReusableDialog(
                            title: "Konfirmasi Logout",
                            content:
                                const Text("Apakah Anda yakin ingin keluar?"),
                            onConfirm: () {
                              controller.logout();
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
