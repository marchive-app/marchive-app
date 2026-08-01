import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marchive/controller/settings/settings_page_controller.dart';
import 'package:marchive/view/common/appbar/gradient_sliver_appbar.dart';
import 'package:marchive/view/common/marchive_design_theme.dart';

class SettingsPage extends GetView<SettingsPageController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          GradientSliverAppBar(
            title: Text('설정', style: MarchiveTextTheme.b20),
            leading: IconButton(
              onPressed: Get.back,
              icon: Icon(Icons.arrow_back),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            sliver: SliverList.list(
              children: [
                SettingsListItem(
                  icon: Icon(Icons.logout, color: Colors.red),
                  label: '로그아웃',
                  onPressed: controller.signOut,
                ),
                SizedBox(height: 16),
                SettingsListItem(
                  icon: Icon(Icons.delete, color: Colors.red),
                  label: '계정 삭제',
                  onPressed: controller.deleteAccount,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsListItem extends StatelessWidget {
  final Widget icon;
  final String label;
  final void Function() onPressed;
  const SettingsListItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        elevation: WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(MarchiveColorScheme.g200),
        padding: WidgetStatePropertyAll(EdgeInsets.all(12)),
      ),
      onPressed: onPressed,
      child: Row(
        children: [
          Align(alignment: Alignment.centerRight, child: icon),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: MarchiveTextTheme.h16,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
