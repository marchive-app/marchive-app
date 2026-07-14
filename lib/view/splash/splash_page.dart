import 'package:flutter/material.dart';
import 'package:marchive/view/common/utils/marchive_design_theme.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MarchiveColorScheme.g0,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Center(child: Text('MARCHIVE')),
      ),
    );
  }
}
