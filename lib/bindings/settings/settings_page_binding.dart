import 'package:get/get.dart';
import 'package:marchive/controller/settings/settings_page_controller.dart';

class SettingsPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(SettingsPageController());
  }
}
