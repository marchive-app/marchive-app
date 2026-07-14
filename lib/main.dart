import 'package:flutter/material.dart';
import 'package:marchive/app_widget.dart';
import 'package:marchive/core/inject_dependencies.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await injectDependencies();
  runApp(const AppWidget());
}
