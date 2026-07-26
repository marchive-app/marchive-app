import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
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
        colorScheme: ColorScheme.fromSeed(
          seedColor: MarchiveColorScheme.g100,
          primary: MarchiveColorScheme.g800,
          dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
          onInverseSurface:
              MarchiveColorScheme.g200, // GptMarkdownThemeData.codeBlockColor
        ),
        scaffoldBackgroundColor: MarchiveColorScheme.g100,
        useMaterial3: true,
        extensions: [
          GptMarkdownThemeData(
            brightness: Brightness.light,
            h1: MarchiveTextTheme.b32,
            h2: MarchiveTextTheme.b28,
            h3: MarchiveTextTheme.b24,
            h4: MarchiveTextTheme.b20,
            h5: MarchiveTextTheme.b16,
            h6: MarchiveTextTheme.b14,
            highlightColor: MarchiveColorScheme.g200,
            hrLineColor: MarchiveColorScheme.g300,
          ),
        ],
      ),
      title: 'Marchive',
      getPages: allPages,
    );
  }
}
