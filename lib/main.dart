import 'package:flutter/material.dart';
import 'package:max_finder_app/core/themes/app_theme.dart';
import 'package:max_finder_app/features/max_finder/presentation/pages/max_finder_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // 1. Oculta el banner de "debug".
      debugShowCheckedModeBanner: false,
      
      // 2. Aplica el tema que definiste.
      theme: AppTheme.lightTheme,
      
      home: const MaxFinderPage(),
    );
  }
}