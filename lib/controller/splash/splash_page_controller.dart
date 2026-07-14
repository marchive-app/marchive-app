import 'package:marchive/core/template_controller.dart';

class SplashPageController extends TemplateController {
  @override
  void onReady() {
    super.onReady();
    // Todo: 로그인
    // global.setRefreshAccessToken();
    // final login = await global.refreshAccessToken();
    // if (login) {
    router.toSearchOffAll();
    // }
  }
}
