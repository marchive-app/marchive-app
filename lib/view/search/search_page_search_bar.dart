import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marchive/controller/search/search_page_controller.dart';
import 'package:marchive/view/common/marchive_design_theme.dart';

class SearchPageSearchBar extends GetView<SearchPageController> {
  const SearchPageSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white.withValues(alpha: 0), Colors.white],
        ),
      ),
      child: SafeArea(
        top: false,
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
                BoxShadow(blurRadius: 14, color: MarchiveColorScheme.g200),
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
    );
  }
}
