import 'package:get/route_manager.dart';
import 'package:pas_mobile_11pplg1_22/Bindings/home_binding.dart';
import 'package:pas_mobile_11pplg1_22/Pages/register_page.dart';
import 'package:pas_mobile_11pplg1_22/Routes/routes.dart';
import 'package:pas_mobile_11pplg1_22/Bindings/login_api_binding.dart';
import 'package:pas_mobile_11pplg1_22/Pages/login_api_page.dart';
import 'package:pas_mobile_11pplg1_22/Bindings/splashscreen_binding.dart';
import 'package:pas_mobile_11pplg1_22/Pages/splashscreen_page.dart';
import 'package:pas_mobile_11pplg1_22/Pages/home_page.dart';
import 'package:pas_mobile_11pplg1_22/Pages/list_page.dart';
import 'package:pas_mobile_11pplg1_22/Pages/favorite_page.dart';
import 'package:pas_mobile_11pplg1_22/Pages/profile_page.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.loginApi,
      page: () => LoginApiPage(),
      binding: LoginApiBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => RegisterPage(),
    ),
    GetPage(
      name: AppRoutes.splashScreen,
      page: () => SplashScreenPage(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: AppRoutes.home, 
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(name: AppRoutes.list, page: () => ListPage()),
    GetPage(name: AppRoutes.favorite, page: () => FavoritePage()),
    GetPage(
      name: AppRoutes.profile, 
      page: () => ProfilePage(),
      binding: LoginApiBinding(),
      ),
  ];
}