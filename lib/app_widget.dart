import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marchive/core/global_controller.dart';
import 'package:marchive/core/pages.dart';
import 'package:marchive/view/common/utils/marchive_design_theme.dart';

class AppWidget extends GetView<GlobalController> {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // supportedLocales: const [Locale('ko')],
      initialRoute: Routes.LOGIN,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: MarchiveColorScheme.g100),
        useMaterial3: true,
      ),
      title: 'Marchive',
      getPages: allPages,
    );
  }
}
