import 'package:flutter/material.dart';
import 'package:marchive/core/template_controller.dart';

class SearchPageController extends TemplateController {
  TextEditingController searchController = TextEditingController();
  Future<void> signOut() async {
    isLoading = true;
    final result = await auth.handleSignOut();
    if (result) {
      router.toLoginOffAll();
    }
    isLoading = false;
  }
}
