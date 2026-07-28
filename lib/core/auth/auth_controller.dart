import 'dart:developer';

import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:marchive/config.dart';
import 'package:marchive/core/auth/auth_repository.dart';
import 'package:marchive/repository/core/i_connection.dart';

class AuthController extends GetxController {
  final _authRepo = Get.find<AuthRepository>();
  final _connection = Get.find<IConnection>();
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
          serverClientId: EnvironmentConfig.googleServerClientId, // 백엔드용,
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
      log("ID Token: $idToken");
      return await _handleGetUserInfo(idToken);
    } else {
      print("구글 로그인 실패");
      return false;
    }
  }

  Future<bool> _handleGetUserInfo(String idToken) async {
    final res = await _authRepo.signIn(idToken: idToken);
    print("@@@@@@@@res: $res");
    return await res.fold(
      (l) async {
        print(l);
        return false;
      },
      (r) async {
        final accessToken = r["accessToken"];
        final refreshToken = r["refreshToken"];
        log("accessToken: $accessToken");
        log("refreshToken: $refreshToken");
        await _connection.setNewToken(
          accessToken: accessToken!,
          refreshToken: refreshToken!,
        );
        return true;
      },
    );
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
