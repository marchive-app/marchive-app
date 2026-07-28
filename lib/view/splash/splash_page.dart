import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marchive/controller/splash/splash_page_controller.dart';
import 'package:marchive/view/common/utils/marchive_design_theme.dart';
import 'package:marchive/view/common/utils/marchive_picture_asset.dart';

class SplashPage extends GetView<SplashPageController> {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MarchiveColorScheme.g0,
      body: Expanded(
        child: Center(
          child: SizedBox(
            width: 120,
            child: MarchivePictureAsset(
              assetType: MarchivePictureAssetType.marchiveCharacter,
            ),
          ),
        ),
      ),
    );
  }
}
