import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:marchive/config.dart';

class AuthRepository {
  static const String baseUrl = EnvironmentConfig.backEndUrl;
  final Dio _authDio = Dio(BaseOptions(baseUrl: baseUrl));

  Future<Either<String, Map<String, String>>> signIn({
    required String idToken,
  }) async {
    try {
      final response = await _authDio.post(
        '/api/auth/login',
        data: {'idToken': idToken},
      );
      final accessToken = response.data['accessToken'] as String?;
      final refreshToken = response.data['refreshToken'] as String?;
      if (accessToken == null || refreshToken == null) {
        print('로그인 실패: 토큰이 없습니다.');
        return left('정상적으로 로그인 정보를 불러오지 못했어요. 잠시 후 다시 시도해주세요.');
      }
      // TODO: 유저 정보 추가
      return right({'accessToken': accessToken, 'refreshToken': refreshToken});
    } catch (e) {
      print(e);
      return left('정상적으로 로그인 정보를 불러오지 못했어요. 잠시 후 다시 시도해주세요.');
    }
  }

  Future<Either<String, Map<String, String>>> refreshTokens({
    required String oldRefreshToken,
  }) async {
    log("refresh하기 위한 refreshtoken: $oldRefreshToken");
    try {
      final res = await _authDio.post(
        '/api/auth/refresh',
        data: {'refreshToken': oldRefreshToken}, // 서버 스펙에 맞게 전달
      );
      final newAccessToken = res.data['accessToken'] as String?;
      final newRefreshToken = res.data['refreshToken'] as String?;
      if (newAccessToken == null || newRefreshToken == null) {
        return left('토큰 갱신에 실패했습니다.');
      }
      return right({
        'accessToken': newAccessToken,
        'refreshToken': newRefreshToken,
      });
    } catch (e) {
      print(e);
      return left('토큰 갱신에 실패했습니다.');
    }
  }
}
