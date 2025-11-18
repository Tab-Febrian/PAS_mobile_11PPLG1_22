import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/login_api_controller.dart';
import 'package:pas_mobile_11pplg1_22/Routes/routes.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_button.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_card.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_text.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_textfield.dart';

class LoginApiPage extends StatelessWidget {
  LoginApiPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final loginController = Get.find<LoginApiController>();

    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: SingleChildScrollView(
          child: ReusableCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(
                  Icons.person,
                  size: 100,
                  color: Colors.teal,
                ),
                const SizedBox(height: 10),
                const ReusableText(
                  text: 'Welcome!',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 30),
                ReusableTextField(
                  label: "Username",
                  controller: loginController.usernameController,
                ),
                const SizedBox(height: 16),
                ReusableTextField(
                  label: "Password",
                  controller: loginController.passwordController,
                  isPassword: true,
                ),
                const SizedBox(height: 30),
                ReusableButton(
                  text: 'Login',
                  color: Colors.teal,
                  onPressed: () {
                    loginController.login();
                  },
                ),
                const SizedBox(height: 20),
                ReusableButton(
                  text: 'Register',
                  color: Colors.teal,
                  onPressed: () {
                    Get.toNamed(AppRoutes.register);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
