import 'package:get/get.dart';
import 'package:marchive/bindings/login/login_page_binding.dart';
import 'package:marchive/bindings/search/search_page_binding.dart';
import 'package:marchive/bindings/settings/settings_page_binding.dart';
import 'package:marchive/bindings/splash/splash_page_binding.dart';
import 'package:marchive/view/login/login_page.dart';
import 'package:marchive/view/search/search_page.dart';
import 'package:marchive/view/settings/settings_page.dart';
import 'package:marchive/view/splash/splash_page.dart';

part 'routes.dart';

List<GetPage> allPages = [
  GetPage(
    name: Routes.INITIAL,
    page: () => const SplashPage(),
    binding: SplashPageBinding(),
    transition: Transition.noTransition,
  ),
  GetPage(
    name: Routes.SEARCH,
    page: () => const SearchPage(),
    binding: SearchPageBinding(),
    transition: Transition.noTransition,
  ),
  GetPage(
    name: Routes.LOGIN,
    page: () => const LoginPage(),
    binding: LoginPageBinding(),
    transition: Transition.noTransition,
  ),
  GetPage(
    name: Routes.SETTINGS,
    page: () => const SettingsPage(),
    binding: SettingsPageBinding(),
    transition: Transition.rightToLeft,
    transitionDuration: Duration(milliseconds: 200),
  ),
];
