import 'package:get/get.dart';
import 'package:marchive/core/pages/pages.dart';

abstract class IMarchiveRouter {
  void toSplashOffAll<T>();
  void toSearchOffAll<T>();
  void toLoginOffAll<T>();
  void toSettings<T>();
}

class MarchiveRouter implements IMarchiveRouter {
  @override
  void toSplashOffAll<T>() {
    Get.offAllNamed(Routes.INITIAL);
  }

  @override
  void toSearchOffAll<T>() {
    Get.offAllNamed(Routes.SEARCH);
  }

  @override
  void toLoginOffAll<T>() {
    Get.offAllNamed(Routes.LOGIN);
  }

  @override
  void toSettings<T>() {
    Get.toNamed(Routes.SETTINGS);
  }
}
