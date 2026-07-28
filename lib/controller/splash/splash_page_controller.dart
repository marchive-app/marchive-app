import 'package:get/get.dart';
import 'package:marchive/core/template_controller.dart';
import 'package:marchive/repository/user_repository.dart';

class SplashPageController extends TemplateController {
  final _userRepo = Get.find<UserRepository>();
  @override
  Future<void> onReady() async {
    super.onReady();
    // TODO: 유저 정보 가져오는걸로 변경
    final res = await _userRepo.test();
    // final res = await _userRepo.getUser();
    res.fold(
      (l) {
        print("로그인 실패: $l");
        router.toLoginOffAll();
      },
      (r) {
        print("로그인 성공: $r");
        router.toSearchOffAll();
      },
    );
  }
}
