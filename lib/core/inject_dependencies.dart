import 'package:get/get.dart';
import 'package:marchive/core/auth/auth_controller.dart';
import 'package:marchive/core/auth/auth_repository.dart';
import 'package:marchive/core/connection.dart';
import 'package:marchive/core/global_controller.dart';
import 'package:marchive/core/pages/router.dart';
import 'package:marchive/repository/chat_repository.dart';
import 'package:marchive/repository/core/i_connection.dart';
import 'package:marchive/repository/user_repository.dart';

Future<void> injectDependencies() async {
  // 아래 순서 바꾸지 말기
  Get.put<AuthRepository>(AuthRepository());
  Get.put<IConnection>(MarchiveConnection());
  Get.put<AuthController>(AuthController());
  Get.put<IMarchiveRouter>(MarchiveRouter());
  Get.put<GlobalController>(GlobalController());

  Get.put<UserRepository>(UserRepository());
  Get.put<ChatRepository>(ChatRepository());
}
