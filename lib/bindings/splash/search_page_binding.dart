import 'package:get/get.dart';
import 'package:marchive/controller/search/search_page_controller.dart';

class SearchPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(SearchPageController());
  }
}
