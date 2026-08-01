import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:marchive/view/common/marchive_design_theme.dart';

class GradientSliverAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final Widget? leading;
  final Widget? title;
  final bool displayLeading;
  const GradientSliverAppBar({
    super.key,
    this.leading,
    this.displayLeading = true,
    this.title,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      leading: leading,
      automaticallyImplyLeading: displayLeading,
      title: title,
      pinned: true,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              MarchiveColorScheme.g100.withValues(alpha: 0.8),
              MarchiveColorScheme.g100.withValues(alpha: 0),
            ],
            stops: const [0.6, 1.0],
          ),
        ),
      ),
      // forceMaterialTransparency: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: const SystemUiOverlayStyle(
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
  }
}
