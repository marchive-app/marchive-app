import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marchive/core/global_controller.dart';
import 'package:marchive/core/pages.dart';

class AppWidget extends GetView<GlobalController> {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // supportedLocales: const [Locale('ko')],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        useMaterial3: true,
      ),
      title: 'Marchive',
      getPages: allPages,
    );
  }
}
