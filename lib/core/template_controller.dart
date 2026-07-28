import 'package:get/get.dart';
import 'package:marchive/core/auth/auth_controller.dart';
import 'package:marchive/core/global_controller.dart';
import 'package:marchive/core/pages/router.dart';

abstract class TemplateController extends GetxController {
  final global = Get.find<GlobalController>();
  final auth = Get.find<AuthController>();

  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;
  set isLoading(bool value) => _isLoading.value = value;

  IMarchiveRouter get router => global.router;

  @override
  Future<void> onInit() async {
    super.onInit();
  }
}
