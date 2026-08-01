import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:marchive/app_widget.dart';
import 'package:marchive/core/inject_dependencies.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await injectDependencies();

  // 시스템 UI 스타일 설정
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      // [상단 상태바 설정]
      statusBarColor: Colors.transparent, // 투명하게 설정 (또는 원하는 색상)
      statusBarIconBrightness:
          Brightness.dark, // 상단 아이콘 색상 (dark: 검은색, light: 흰색)
      // [하단 안드로이드 시스템 네비게이션 바 설정]
      systemNavigationBarColor: Colors.transparent, // 하단 바 배경색 (예: 흰색)
      systemNavigationBarIconBrightness:
          Brightness.dark, // 하단 바 아이콘 색상 (dark: 검은색)
      systemNavigationBarDividerColor:
          Colors.transparent, // 하단 바와 앱 사이의 구분선 색상 (안드로이드 9 이상)
    ),
  );

  runApp(const AppWidget());
}
