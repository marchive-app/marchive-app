import 'package:get/get.dart';
import 'package:marchive/core/pages.dart';

abstract class IMarchiveRouter {
  void toSplashOffAll<T>();
  void toSearchOffAll<T>();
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
}
