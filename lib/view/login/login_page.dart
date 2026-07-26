import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marchive/controller/login/login_page_controller.dart';
import 'package:marchive/view/common/utils/marchive_design_theme.dart';
import 'package:marchive/view/common/utils/marchive_picture_asset.dart';

class LoginPage extends GetView<LoginPageController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SizedBox(
                    width: 120,
                    child: MarchivePictureAsset(
                      assetType: MarchivePictureAssetType.marchiveCharacter,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => controller.signIn("google"),
                child: OauthLoginButton(
                  label: '구글 로그인',
                  icon: MarchivePictureAsset(
                    assetType: MarchivePictureAssetType.google,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OauthLoginButton extends StatelessWidget {
  final String label;
  final Widget icon;
  const OauthLoginButton({super.key, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      decoration: BoxDecoration(
        boxShadow: [BoxShadow(blurRadius: 14, color: MarchiveColorScheme.g200)],
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: MarchiveColorScheme.g200, width: 1),
        color: MarchiveColorScheme.g0,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            icon,
            Text(label, style: MarchiveTextTheme.h16),
            Opacity(opacity: 0, child: icon),
          ],
        ),
      ),
    );
  }
}
