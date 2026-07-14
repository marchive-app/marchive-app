import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marchive/controller/search/search_page_controller.dart';

class SearchPage extends GetView<SearchPageController> {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => {},
          icon: Icon(CupertinoIcons.bookmark_solid),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: Text('Search page')),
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
