import 'package:get/get.dart';
import 'package:marchive/core/auth_controller.dart';
import 'package:marchive/core/global_controller.dart';
import 'package:marchive/core/router.dart';

Future<void> injectDependencies() async {
  Get.put<AuthController>(AuthController());
  Get.put<IMarchiveRouter>(MarchiveRouter());
  Get.put<GlobalController>(GlobalController());
}
