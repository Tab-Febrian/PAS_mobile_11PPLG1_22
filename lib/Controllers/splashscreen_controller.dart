import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_22/Routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    //Check if username is stored
    checkLogin();
  }

  checkLogin()async{
    final prefs = await SharedPreferences.getInstance();
    final saveuser = prefs.getString("username");
    await Future.delayed(Duration(seconds: 5));
    if(saveuser !=null){
      Get.offAllNamed(AppRoutes.home);
    }
    else{
      Get.offAllNamed(AppRoutes.loginApi);
    }
  }
}