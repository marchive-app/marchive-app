import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:marchive/controller/search/search_page_controller.dart';
import 'package:marchive/model/chat/chat.dart';
import 'package:marchive/view/common/appbar/gradient_sliver_appbar.dart';
import 'package:marchive/view/common/marchive_design_theme.dart';

class SearchPageDrawer extends GetView<SearchPageController> {
  const SearchPageDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        side: BorderSide.none,
        borderRadius: BorderRadius.zero,
      ),
      backgroundColor: MarchiveColorScheme.g100,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Stack(
          children: [
            CustomScrollView(
              slivers: [
                GradientSliverAppBar(
                  displayLeading: false,
                  title: Text('Marchive', style: MarchiveTextTheme.b20),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(bottom: 120),
                  sliver: PagingListener(
                    controller: controller.chatPagingController,
                    builder: (context, state, fetchNextPage) =>
                        PagedSliverList<int, Chat>.separated(
                          state: state,
                          fetchNextPage: fetchNextPage,
                          builderDelegate: PagedChildBuilderDelegate(
                            itemBuilder: (context, item, index) => TextButton(
                              onPressed: () =>
                                  controller.changeCurrentChat(item),
                              style: TextButton.styleFrom(
                                alignment: Alignment.centerLeft,
                              ),
                              child: Text(
                                item.title,
                                style: MarchiveTextTheme.h16,
                              ),
                            ),
                          ),

                          separatorBuilder: (context, index) =>
                              SizedBox(height: 0),
                        ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      MarchiveColorScheme.g100.withValues(alpha: 0),
                      MarchiveColorScheme.g100,
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FilledButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            MarchiveColorScheme.g800,
                          ),
                          overlayColor: WidgetStatePropertyAll(
                            MarchiveColorScheme.g100.withValues(alpha: 0.2),
                          ),

                          padding: WidgetStatePropertyAll(EdgeInsets.all(16)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.search, color: MarchiveColorScheme.g100),
                            SizedBox(width: 4),
                            Text(
                              '새 검색',
                              style: MarchiveTextTheme.b16.copyWith(
                                color: MarchiveColorScheme.g100,
                              ),
                            ),
                          ],
                        ),
                        onPressed: () {
                          controller.changeCurrentChat(null);
                        },
                      ),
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
                        // margin: const EdgeInsets.all(16),
                        child: ElevatedButton(
                          style: ButtonStyle(
                            elevation: WidgetStatePropertyAll(0),
                            backgroundColor: WidgetStatePropertyAll(
                              MarchiveColorScheme.g100,
                            ),
                            padding: WidgetStatePropertyAll(EdgeInsets.all(8)),
                            minimumSize: WidgetStatePropertyAll(Size.zero),
                          ),
                          child: CircleAvatar(
                            radius: 20,
                            backgroundImage: AssetImage(
                              'assets/images/marchive_character.png',
                            ),
                          ),
                          onPressed: () {
                            controller.router.toSettings();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
