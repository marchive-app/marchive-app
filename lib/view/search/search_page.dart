import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gpt_markdown/custom_widgets/unordered_ordered_list.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:marchive/controller/search/search_page_controller.dart';
import 'package:marchive/model/chat/message.dart';
import 'package:marchive/view/common/appbar/gradient_appbar.dart';
import 'package:marchive/view/common/marchive_design_theme.dart';
import 'package:marchive/view/common/marchive_picture_asset.dart';
import 'package:marchive/view/search/search_page_drawer.dart';
import 'package:marchive/view/search/search_page_search_bar.dart';

class SearchPage extends GetView<SearchPageController> {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MarchiveColorScheme.g100,
      drawer: SearchPageDrawer(),
      extendBodyBehindAppBar: true,
      extendBody: false,
      body: SearchPageBody(),
      resizeToAvoidBottomInset: true,
      appBar: GradientAppBar(),
    );
  }
}

class SearchPageBody extends GetView<SearchPageController> {
  const SearchPageBody({super.key});

  @override
  Widget build(BuildContext context) {
    final double systemBottomPadding = MediaQuery.paddingOf(context).bottom;
    final double systemTopPadding = MediaQuery.paddingOf(context).top;
    return Stack(
      children: [
        PagingListener(
          controller: controller.messagePagingController,
          builder: (context, state, fetchNextPage) => Obx(() {
            return PagedListView<int, Message>.separated(
              cacheExtent: 2000,
              state: state,
              fetchNextPage: fetchNextPage,
              builderDelegate: PagedChildBuilderDelegate(
                animateTransitions: true,
                itemBuilder: (context, item, index) {
                  return ListViewItem(message: item, index: index);
                },
                noItemsFoundIndicatorBuilder: (context) => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: SizedBox(
                        width: 80,
                        child: MarchivePictureAsset(
                          assetType: MarchivePictureAssetType.marchiveCharacter,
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
              separatorBuilder: (context, index) => SizedBox(height: 16),
              reverse: true,
              padding: EdgeInsets.only(
                top:
                    controller.currentChat.value == null &&
                        !controller.isSearching.value
                    ? 0
                    : systemTopPadding,
                bottom:
                    controller.currentChat.value == null &&
                        !controller.isSearching.value
                    ? 80
                    : 80 + systemBottomPadding,
                left: 8,
                right: 8,
              ),
            );
          }),
        ),
        Align(alignment: Alignment.bottomCenter, child: SearchPageSearchBar()),
      ],
    );
  }
}

class ListViewItem extends GetView<SearchPageController> {
  final Message message;
  final int index;
  const ListViewItem({super.key, required this.message, required this.index});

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
                  child: Text(
                    message.contents,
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
                  controller.isSearching.value && index == 0
                      ? '북마크 검색중...'
                      : '북마크 검색 결과',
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
        child: Column(
          children: [
            GridView.count(
              crossAxisCount: 3,
              padding: EdgeInsets.zero,
              crossAxisSpacing: 4,
              childAspectRatio: 3 / 4,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: message.bookmarkList.map((bookmark) {
                return GestureDetector(
                  onTap: () {
                    controller.launchExternalBrowser(bookmark.contentUrl);
                  },
                  child: ClipRRect(
                    // borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      bookmark.thumbnailUrl,
                      fit: BoxFit.cover, // 3:4 비율 박스에 꽉 차게 크롭
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: MarchiveColorScheme.g200,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: MarchiveColorScheme.g200,
                          child: const Icon(
                            Icons.broken_image,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 16),
            // TODO: 마크다운 링크 작성 시 ""로 설명 있으면 인식 안되는 문제
            GptMarkdown(
              message.contents,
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
