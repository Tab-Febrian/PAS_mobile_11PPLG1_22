import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Controllers/login_api_controller.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_button.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_card.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_text.dart';
import 'package:pas_mobile_11pplg1_22/Widgets/reusable_textfield.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final registerController = Get.find<LoginApiController>();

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
                  text: 'Register',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 30),
                ReusableTextField(
                  label: "Email",
                  controller: registerController.emailController,
                ),
                const SizedBox(height: 16),
                ReusableTextField(
                  label: "Username",
                  controller: registerController.usernameControllerRegister,
                ),
                const SizedBox(height: 16),
                ReusableTextField(
                  label: "Full Name",
                  controller: registerController.nameController,
                ),
                const SizedBox(height: 16),
                ReusableTextField(
                  label: "Password",
                  controller: registerController.passwordControllerRegister  ,
                  isPassword: true,
                ),
                const SizedBox(height: 30),
                ReusableButton(
                  text: 'Login',
                  color: Colors.teal,
                  onPressed: () {
                    registerController.register();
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
