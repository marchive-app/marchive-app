import 'package:marchive/core/template_controller.dart';

class SettingsPageController extends TemplateController {
  // @override
  // void onInit() {
  //   super.onInit();
  // }

  Future<void> signOut() async {
    isLoading = true;
    final result = await auth.handleSignOut();
    if (result) {
      router.toLoginOffAll();
    }
    isLoading = false;
  }

  Future<void> deleteAccount() async {}
}
