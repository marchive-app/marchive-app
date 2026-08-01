import 'package:google_sign_in/google_sign_in.dart';
import 'package:marchive/core/template_controller.dart';
import 'package:marchive/view/common/utils/toast.dart';

class LoginPageController extends TemplateController {
  Future<void> signIn(String issuer) async {
    isLoading = true;
    if (GoogleSignIn.instance.supportsAuthenticate()) {
      try {
        // 구글 로그인 시도
        final result = await auth.handleSignIn();
        if (result) {
          router.toSearchOffAll();
        } else {
          throw Error();
        }
      } catch (e) {
        showToast(message: '정상적으로 로그인하지 못했어요.');
      }
    } else {
      // Todo: 웹뷰 기반 로그인 구현
      showToast(message: '구글 로그인이 불가한 기종입니다.');
    }
    isLoading = false;
  }
}
