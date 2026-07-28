import 'package:google_sign_in/google_sign_in.dart';
import 'package:marchive/core/template_controller.dart';

class LoginPageController extends TemplateController {
  Future<void> signIn(String issuer) async {
    isLoading = true;
    if (GoogleSignIn.instance.supportsAuthenticate()) {
      try {
        // 구글 로그인 시도
        final result = await auth.handleSignIn();
        if (result) {
          // 로그인 성공
          print("로그인 성공");
          router.toSearchOffAll();
        } else {
          // 로그인 실패
          // Todo: 에러 처리

          print('에러: 로그인 실패');
        }
      } catch (e) {
        // Todo: 에러 처리
        print('에러: $e');
      }
    } else {
      // Todo: 웹뷰 기반 로그인 구현
      print("구글 로그인 패키지 지원하지 않음");
    }
    isLoading = false;
  }
}
