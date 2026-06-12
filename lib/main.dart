import 'package:flutter/material.dart';

import 'design_system/theme/app_theme_light.dart';
import 'design_system/theme/app_theme_dark.dart';

void main() {
  runApp(const LmmGalleryApp());
}

class LmmGalleryApp extends StatelessWidget {
  const LmmGalleryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LMM Gallery',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      home: const Scaffold(
        body: Center(child: Text('LMM Gallery')),
      ),
    );
  }
}
