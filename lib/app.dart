import 'package:flutter/material.dart';
import 'constants/theme.dart';
import 'routing/app_router.dart';

/// Main application widget with terminal theme and routing
class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Sujal Abhani - Flutter Architect',
      debugShowCheckedModeBanner: false,
      theme: buildTerminalTheme(),
      routerConfig: appRouter,
    );
  }
}
