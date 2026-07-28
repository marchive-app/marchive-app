import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:gpt_markdown/custom_widgets/unordered_ordered_list.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'package:marchive/controller/search/search_page_controller.dart';
import 'package:marchive/model/chat/message.dart';
import 'package:marchive/view/common/utils/marchive_design_theme.dart';
import 'package:marchive/view/common/utils/marchive_picture_asset.dart';

class SearchPage extends GetView<SearchPageController> {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        // backgroundColor: MarchiveColorScheme.g100,
        drawer: Drawer(
          shape: const RoundedRectangleBorder(
            side: BorderSide.none, // 외각선(Border) 완벽 제거
            borderRadius: BorderRadius.zero, // 모서리 곡률 제거 (필요시)
          ),
          backgroundColor: MarchiveColorScheme.g100,
          child: SafeArea(
            child: Column(
              children: [
                Expanded(child: Text("안녕하세요.")),
                // TODO: 지우기
                TextButton(
                  onPressed: () => controller.test(),
                  child: Text('리프레시 확인용'),
                ),
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 14,
                        color: MarchiveColorScheme.g200,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(
                      color: MarchiveColorScheme.g200,
                      width: 1,
                    ),
                    color: MarchiveColorScheme.g0,
                  ),
                  margin: const EdgeInsets.all(16),
                  child: ElevatedButton(
                    style: ButtonStyle(
                      elevation: WidgetStatePropertyAll(0),
                      backgroundColor: WidgetStatePropertyAll(
                        MarchiveColorScheme.g100,
                      ),
                      padding: WidgetStatePropertyAll(EdgeInsets.all(8)),
                    ),
                    child: SizedBox(
                      height: 40,
                      child: Row(
                        children: [
                          ClipOval(
                            child: MarchivePictureAsset(
                              assetType:
                                  MarchivePictureAssetType.marchiveCharacter,
                            ),
                          ),
                          SizedBox(width: 20),
                          Expanded(
                            child: Text(
                              '마카이브',
                              style: MarchiveTextTheme.h16,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Icon(Icons.logout, color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                    onPressed: () {
                      controller.signOut();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        extendBodyBehindAppBar: true,
        extendBody: false,
        body: SearchPageBody(),
      ),
    );
  }
}

class SearchPageAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SearchPageAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: 0.8),
              Colors.white.withValues(alpha: 0),
            ],
            stops: const [0.6, 1.0],
          ),
        ),
      ),
      leading: IconButton(
        onPressed: Scaffold.of(context).openDrawer,
        icon: Icon(CupertinoIcons.bookmark_solid),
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
        systemNavigationBarColor: Colors.white, // 하단 바 배경색 (예: 흰색)
        systemNavigationBarIconBrightness:
            Brightness.dark, // 하단 바 아이콘 색상 (dark: 검은색)
        systemNavigationBarDividerColor:
            Colors.transparent, // 하단 바와 앱 사이의 구분선 색상 (안드로이드 9 이상)
      ),
    );
  }
}

class SearchPageBody extends GetView<SearchPageController> {
  const SearchPageBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            SearchPageAppBar(),
            Obx(
              () => controller.messageList.isEmpty
                  ? SliverFillRemaining(
                      hasScrollBody: false,

                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                              child: SizedBox(
                                width: 80,
                                child: MarchivePictureAsset(
                                  assetType: MarchivePictureAssetType
                                      .marchiveCharacter,
                                ),
                              ),
                            ),
                            SizedBox(height: 16),
                            Text(
                              // 'Marchive와 잊힌 북마크를 탐색하세요',
                              '검색 기다리는중...',
                              style: MarchiveTextTheme.h20,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  : SliverPadding(
                      padding: const EdgeInsets.only(
                        bottom: 80.0,
                        left: 8,
                        right: 8,
                      ),
                      sliver: SliverList.separated(
                        itemBuilder: (context, index) => ListViewItem(
                          message: controller.messageList[index],
                        ),
                        itemCount: controller.messageList.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 16),
                      ),
                    ),
            ),
          ],
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white.withValues(alpha: 0), Colors.white],
                ),
              ),
              child: Obx(
                () => CupertinoTextField(
                  controller: controller.searchController,
                  suffix: IconButton(
                    onPressed: () {
                      FocusScope.of(context).unfocus();
                      controller.handleSearch();
                    },

                    icon: Icon(CupertinoIcons.search),
                  ),
                  onSubmitted: (value) => controller.handleSearch(),
                  textInputAction: TextInputAction.search,
                  onTapOutside: (event) => Get.focusScope?.unfocus(),
                  decoration: BoxDecoration(
                    color: MarchiveColorScheme.g0,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 14,
                        color: MarchiveColorScheme.g200,
                      ),
                    ],
                  ),
                  autofocus: true,
                  style: MarchiveTextTheme.h16,
                  placeholder: controller.isSearching.value
                      ? '북마크 검색중...'
                      : '찾고 싶은 북마크 검색',
                  placeholderStyle: MarchiveTextTheme.h16.copyWith(
                    color: MarchiveColorScheme.g400,
                  ),
                  prefix: SizedBox(width: 16),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ListViewItem extends GetView<SearchPageController> {
  final Message message;
  const ListViewItem({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    if (message.role == MessageRole.user) {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(width: 36),
              Flexible(
                fit: FlexFit.loose,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: MarchiveColorScheme.g200,
                  ),
                  // TODO: contents 배열 비어있을 때 처리
                  child: Text(
                    // 'gigi',
                    message.contents.first,
                    style: MarchiveTextTheme.h16,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Icon(CupertinoIcons.search, color: MarchiveColorScheme.g400),
              SizedBox(width: 4),
              Obx(
                () => Text(
                  controller.isSearching.value ? '북마크 검색중...' : '북마크 검색 결과',
                  style: MarchiveTextTheme.h14.copyWith(
                    color: MarchiveColorScheme.g400,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    } else if (message.role == MessageRole.assistant) {
      return Container(
        margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        // TODO: 마크다운 링크 작성 시 ""로 설명 있으면 인식 안되는 문제
        child: Column(
          children: [
            GridView.count(
              crossAxisCount: 3,
              children: [
                Container(
                  color: MarchiveColorScheme.g200,
                  width: 150,
                  height: 200,
                ),
                Container(
                  color: MarchiveColorScheme.g200,
                  width: 150,
                  height: 200,
                ),
                Container(
                  color: MarchiveColorScheme.g200,
                  width: 150,
                  height: 200,
                ),
              ],
              padding: EdgeInsets.zero,
              crossAxisSpacing: 4,
              childAspectRatio: 3 / 4,
              shrinkWrap: true,
            ),
            // SingleChildScrollView(
            //   scrollDirection: Axis.horizontal,
            //   physics: ClampingScrollPhysics(),
            //   child: Row(
            //     children: [
            //       Container(color: Colors.orange, width: 150, height: 200),
            //       SizedBox(width: 4),
            //       Container(color: Colors.orange, width: 150, height: 200),
            //       SizedBox(width: 4),
            //       Container(color: Colors.orange, width: 150, height: 200),
            //     ],
            //   ),
            // ),
            SizedBox(height: 16),
            GptMarkdown(
              // TODO: contents 배열 비어있을 때 처리
              message.contents.first,
              style: MarchiveTextTheme.h16,
              orderedListBuilder: (context, no, child, config) =>
                  OrderedListView(
                    no: "$no.",
                    textDirection: config.textDirection,
                    style: config.style,
                    child: child,
                  ),
              onLinkTap: (url, title) => controller.launchExternalBrowser(url),
            ),
          ],
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}
