import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg1_22/Models/login_model.dart';
import 'package:pas_mobile_11pplg1_22/Models/register_model.dart';
import 'package:pas_mobile_11pplg1_22/Network/client_network.dart';
import 'package:pas_mobile_11pplg1_22/Routes/routes.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginApiController extends GetxController {
  final emailController = TextEditingController();
  final usernameController = TextEditingController();
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameControllerRegister = TextEditingController();
  final passwordControllerRegister = TextEditingController();
  var name = "User Default".obs;
  var email = "user@example.com".obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  void register() async {
    isLoading.value = true;

    try {
      final response = await ClientNetwork.postRequest('latihan/register-user', {
            "username": usernameControllerRegister.text.trim(),
            "password": passwordControllerRegister.text.trim(),
            "full_name": nameController.text.trim(),
            "email": emailController.text.trim(),
          });

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        if (data["status"] == true) {
          final registerData = RegisterModel.fromJson(data);

          final prefs = await SharedPreferences.getInstance();
          await prefs.setString("username", usernameControllerRegister.text.trim());
          await prefs.setString("full_name", nameController.text.trim());
          await prefs.setString("email", emailController.text.trim());

          Get.offAllNamed(AppRoutes.loginApi);

          Get.snackbar(
            "Register Berhasil!",
            registerData.message,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } else {
          Get.snackbar(
            "Register Gagal",
            data["message"],
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }

    isLoading.value = false;
  }

  login() async {
    isLoading.value = true;
    print('[DEBUG] Mulai proses login...');
    print('Username: ${usernameController.text.trim()}');
    print('Password: ${passwordController.text.trim()}');

    try {
      final response = await ClientNetwork.postRequest('latihan/login', {
        'username': usernameController.text.trim(),
        'password': passwordController.text.trim(),
      });

      print('[DEBUG] Response Status Code: ${response.statusCode}');
      print('[DEBUG] Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == true) {
          print('[DEBUG] Login berhasil, status = true');

          final loginData = LoginModel.fromJson(data);
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', loginData.token);
          await prefs.setString('username', usernameController.text.trim());

          print('[DEBUG] Token disimpan: ${loginData.token}');
          print('[DEBUG] Username disimpan: ${usernameController.text.trim()}');

          name.value = usernameController.text.trim();
          email.value = "${usernameController.text.trim()}@gmail.com";

          Get.snackbar(
            'Login Berhasil!',
            loginData.message,
            backgroundColor: const Color.fromARGB(255, 61, 161, 61),
            snackPosition: SnackPosition.TOP,
            colorText: Colors.white,
            margin: const EdgeInsets.all(10),
          );

          Get.offAllNamed(AppRoutes.home);
        } else {
          print('[DEBUG] Login gagal, status = false');
          print('[DEBUG] Pesan dari server: ${data['message']}');

          Get.snackbar(
            'Login Gagal!',
            data['message'] ?? 'Username atau password salah.',
            backgroundColor: const Color.fromARGB(255, 161, 61, 61),
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: const EdgeInsets.all(10),
          );
        }
      } else {
        print('[DEBUG] Server error, kode: ${response.statusCode}');

        Get.snackbar(
          'Error',
          'Server error: ${response.statusCode}',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(10),
        );
      }
    } catch (e) {
      print('[DEBUG] Terjadi error saat login: $e');

      Get.snackbar(
        'Error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(10),
      );
    } finally {
      isLoading.value = false;
      print('[DEBUG] Selesai proses login.');
    }
  }

  logout() async {
    print('[DEBUG] Logout dimulai...');
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    print('[DEBUG] SharedPreferences dibersihkan.');
    Get.offAllNamed(AppRoutes.splashScreen);
    print('[DEBUG] Berhasil logout, dialihkan ke splashscreen.');
  }
}