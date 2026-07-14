import 'package:marchive/core/template_controller.dart';

class SplashPageController extends TemplateController {
  @override
  void onReady() {
    super.onReady();
    // Todo: 자동 로그인
    // global.setRefreshAccessToken();
    // final login = await global.refreshAccessToken();
    final login = false;
    if (login) {
      router.toSearchOffAll();
    } else {
      router.toLoginOffAll();
    }
  }
}
