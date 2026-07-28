import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart' hide Response;
import 'package:marchive/config.dart';
import 'package:marchive/core/auth/auth_repository.dart';
import 'package:marchive/core/pages/pages.dart';
import 'package:marchive/repository/core/i_connection.dart';

class MarchiveConnection extends IConnection {
  static const String baseUrl = EnvironmentConfig.backEndUrl;
  static const accessTokenKey = 'MARCHIVE_ACCESS_TOKEN';
  static const refreshTokenKey = 'MARCHIVE_REFRESH_TOKEN';

  final Dio _dio = Dio(BaseOptions(baseUrl: baseUrl));
  final AuthRepository authRepository = Get.find<AuthRepository>();
  final _storage = const FlutterSecureStorage();
  final Map<String, String> _headers = {"Content-Type": "application/json"};

  MarchiveConnection() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        // 1. 모든 API 요청을 보낼 때 가로채서 Access Token을 헤더에 삽입
        onRequest: (options, handler) async {
          options.headers.addAll(_headers);
          return handler.next(options);
        },

        // 2. 서버로부터 응답 에러를 받았을 때 가로채기 (403 토큰 만료 처리)
        onError: (DioException e, handler) async {
          // 서버에서 Access Token이 만료되었다고 403 에러를 보낸 경우
          if (e.response?.statusCode == 403) {
            final refreshToken = await getValueFromStorage(refreshTokenKey);

            if (refreshToken != null) {
              try {
                // 토큰 갱신 API 호출
                final response = await authRepository.refreshTokens(
                  oldRefreshToken: refreshToken,
                );

                return await response.fold(
                  (l) async {
                    // 토큰 갱신 실패
                    print(l);
                    await _storage.deleteAll();
                    Get.offAllNamed(Routes.LOGIN);
                    return handler.reject(e); // 원래 에러 그대로 반환
                  },
                  (r) async {
                    // 성공적으로 새 토큰을 받았다면 Secure Storage 업데이트
                    print("토큰 갱신에 성공했습니다.");
                    final String newAccessToken = r['accessToken']!;
                    final String newRefreshToken = r['refreshToken']!;
                    setNewToken(
                      accessToken: newAccessToken,
                      refreshToken: newRefreshToken,
                    );
                    final String authorizationHeader = 'Bearer $newAccessToken';
                    _headers['Authorization'] = authorizationHeader;
                    e.requestOptions.headers['Authorization'] =
                        authorizationHeader;

                    // 새 토큰을 장착한 옵션으로 재요청
                    final retryResponse = await _dio.fetch(e.requestOptions);
                    return handler.resolve(retryResponse);
                  },
                );
              } catch (refreshError) {
                // Refresh Token마저 만료되었거나 유효하지 않은 경우 -> 완전한 로그아웃 처리
                await _storage.deleteAll();
                Get.offAllNamed(Routes.LOGIN); // 로그인 화면으로 쫓아냄
                return handler.reject(e);
              }
            } else {
              // Refresh Token이 아예 없는 경우
              await _storage.deleteAll();
              Get.offAllNamed(Routes.LOGIN);
            }
          }
          // 401 에러가 아닌 다른 에러는 그대로 통과
          return handler.next(e);
        },
      ),
    );
  }

  @override
  Future<String?> getValueFromStorage(String key) async {
    return await _storage.read(key: key);
  }

  @override
  Future<void> setNewToken({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.write(key: accessTokenKey, value: accessToken);
    await _storage.write(key: refreshTokenKey, value: refreshToken);
    final String authorizationHeader = 'Bearer $accessToken';
    _headers['Authorization'] = authorizationHeader;
  }

  @override
  Future<void> deleteTokenToStorage({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.deleteAll();
  }

  // GET
  @override
  Future<Response> get(String uri, {dynamic data}) async {
    final res = await _dio.get(uri, data: data);
    return res;
  }

  // POST
  @override
  Future<Response> post(String uri, {dynamic data}) async {
    final res = await _dio.post(uri, data: data);
    return res;
  }

  // DELETE
  @override
  Future<Response> delete(String uri, {dynamic data}) async {
    final res = await _dio.delete(uri, data: data);
    return res;
  }

  // PUT
  @override
  Future<Response> put(String uri, {dynamic data}) async {
    final res = await _dio.put(uri, data: data);
    return res;
  }

  // PATCH
  @override
  Future<Response> patch(String uri, {dynamic data}) async {
    final res = await _dio.patch(uri, data: data);
    return res;
  }
}
