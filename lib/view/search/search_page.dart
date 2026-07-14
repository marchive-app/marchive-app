import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:marchive/controller/search/search_page_controller.dart';

class SearchPage extends GetView<SearchPageController> {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => {},
          icon: Icon(CupertinoIcons.bookmark_solid),
        ),
        systemOverlayStyle: const SystemUiOverlayStyle(
          // [상단 상태바 설정]
          statusBarColor: Colors.transparent, // 투명하게 설정 (또는 원하는 색상)
          statusBarIconBrightness:
              Brightness.dark, // 상단 아이콘 색상 (dark: 검은색, light: 흰색)
          // [하단 안드로이드 시스템 네비게이션 바 설정]
          systemNavigationBarColor: Colors.white, // 하단 바 배경색 (예: 흰색)
          systemNavigationBarIconBrightness:
              Brightness.dark, // 하단 바 아이콘 색상 (dark: 검은색)
          systemNavigationBarDividerColor:
              Colors.transparent, // 하단 바와 앱 사이의 구분선 색상 (안드로이드 9 이상)
        ),
      ),
      extendBodyBehindAppBar: true,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: Container(color: Colors.amber, child: Text('Search page')),
            ),
            TextButton(onPressed: controller.signOut, child: Text('로그아웃하기')),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CupertinoTextField(
                controller: controller.searchController,
                suffix: IconButton(
                  onPressed: () => {},
                  icon: Icon(CupertinoIcons.search),
                ),
                onTapOutside: (event) => Get.focusScope?.unfocus(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
