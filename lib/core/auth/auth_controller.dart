import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:marchive/config.dart';
import 'package:marchive/core/auth/auth_repository.dart';
import 'package:marchive/repository/core/i_connection.dart';

class AuthController extends GetxController {
  final _authRepo = Get.find<AuthRepository>();
  final _connection = Get.find<IConnection>();

  @override
  Future<void> onInit() async {
    super.onInit();
    final GoogleSignIn signIn = GoogleSignIn.instance;
    signIn
        .initialize(
          // clientId: "" // IOS용
          serverClientId: EnvironmentConfig.googleServerClientId, // 백엔드용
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
      return await _handleGetUserInfo(idToken);
    } else {
      return false;
    }
  }

  Future<bool> _handleGetUserInfo(String idToken) async {
    final res = await _authRepo.signIn(idToken: idToken);
    return await res.fold(
      (l) async {
        print(l);
        return false;
      },
      (r) async {
        final accessToken = r["accessToken"];
        final refreshToken = r["refreshToken"];
        await _connection.setNewToken(
          accessToken: accessToken!,
          refreshToken: refreshToken!,
        );
        return true;
      },
    );
  }

  Future<void> _handleAuthenticationError(Object e) async {
    print("auth error: $e");
  }

  Future<bool> handleSignOut() async {
    await GoogleSignIn.instance.disconnect();
    return true;
  }
}
