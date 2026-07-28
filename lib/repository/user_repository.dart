import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:marchive/config.dart';
import 'package:marchive/repository/core/i_connection.dart';

class UserRepository {
  static const String baseUrl = EnvironmentConfig.backEndUrl;
  final _connection = Get.find<IConnection>();

  // TODO: 테스트 지우기
  Future<Either<String, String>> test() async {
    try {
      final response = await _connection.get('/api/auth/validate');
      print("response: $response");
      // TODO: 유저 객체로 변환
      return right('abc@gmail.com');
    } catch (e) {
      return left('로그인 에러');
    }
  }

  Future<Either<String, String>> getUser() async {
    try {
      final response = await _connection.get('/api/user/me');
      // TODO: 유저 객체로 변환
      return right('abc@gmail.com');
    } catch (e) {
      return left('로그인 에러');
    }
  }
}
