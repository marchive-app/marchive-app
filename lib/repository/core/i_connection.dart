import 'package:dio/dio.dart';

abstract class IConnection {
  Future<void> setNewToken({
    required String accessToken,
    required String refreshToken,
  });
  Future<String?> getValueFromStorage(String key);
  Future<void> deleteTokenToStorage({
    required String accessToken,
    required String refreshToken,
  });

  Future<Response> get(String uri, {dynamic data});
  Future<Response> post(String uri, {dynamic data});
  Future<Response> delete(String uri, {dynamic data});
  Future<Response> put(String uri, {dynamic data});
  Future<Response> patch(String uri, {dynamic data});
}
