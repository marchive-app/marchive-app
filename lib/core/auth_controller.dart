import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:marchive/config.dart';

class AuthController extends GetxController {
  final _currentUser = Rx<String?>(null);
  final _errorMessage = ''.obs;

  String? get currentUser => _currentUser.value;

  @override
  Future<void> onInit() async {
    super.onInit();
    final GoogleSignIn signIn = GoogleSignIn.instance;
    signIn
        .initialize(
          // clientId: "" // IOS용,
          serverClientId: AppConfig.googleServerClientId, // 백엔드용,
        )
        .then((_) {
          signIn.authenticationEvents
              .listen(_handleAuthenticationEvent)
              .onError(_handleAuthenticationError);

          /// 구글 자동로그인 => 위젯 잠깐 켜짐
          // signIn.attemptLightweightAuthentication();
        });
  }

  Future<void> _handleAuthenticationEvent(
    GoogleSignInAuthenticationEvent event,
  ) async {
    final GoogleSignInAccount? user = switch (event) {
      GoogleSignInAuthenticationEventSignIn() => event.user,
      GoogleSignInAuthenticationEventSignOut() => null,
    };
  }

  Future<bool> handleSignIn() async {
    final user = await GoogleSignIn.instance.authenticate();

    const List<String> scopes = <String>['email', 'profile'];

    final GoogleSignInClientAuthorization? authorization = await user
        .authorizationClient
        .authorizationForScopes(scopes);
    final idToken = user.authentication.idToken;
    if (idToken != null && authorization != null) {
      // Todo: _handleGetUserInfo 구현 후 아래 두줄 삭제
      print("유저: ${user}");
      print("id token: $idToken");
      _currentUser.value = user.email;
      _errorMessage.value = '';

      return await _handleGetUserInfo(idToken);
    } else {
      return false;
    }
  }

  Future<bool> _handleGetUserInfo(String idToken) async {
    //Todo: 백엔드에서 유저 정보 확인 후 회원가입 혹은 로그인 처리
    // _currentUser.value = user;
    // _errorMessage.value = '';
    return true;
  }

  Future<void> _handleAuthenticationError(Object e) async {
    _currentUser.value = null;
    _errorMessage.value = e is GoogleSignInException
        ? e.toString()
        : 'Unknown error: $e';
  }

  Future<bool> handleSignOut() async {
    await GoogleSignIn.instance.disconnect();
    return true;
  }
}
