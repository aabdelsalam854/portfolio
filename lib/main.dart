import 'package:flutter/material.dart';

import 'core/app_theme.dart';
import 'pages/portfolio_page.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ahmed Abdelsalam // Flutter Developer',
      theme: AppTheme.dark,
      home: const PortfolioPage(),
    );
  }
}
