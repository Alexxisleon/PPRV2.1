import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const InstagramFeedApp());
}

class InstagramFeedApp extends StatelessWidget {
  const InstagramFeedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Instagram Feed UI',
      scrollBehavior: const _InstagramScrollBehavior(),
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: const ColorScheme.light(
          primary: Colors.black,
          secondary: Color(0xFFE1306C),
          surface: Colors.white,
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: Colors.black,
            letterSpacing: -1.2,
          ),
          titleMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.black87,
            height: 1.4,
          ),
          bodySmall: TextStyle(fontSize: 12, color: Color(0xFF6E6E6E)),
        ),
        dividerColor: const Color(0xFFEEEEEE),
        iconTheme: const IconThemeData(color: Colors.black, size: 24),
      ),
      home: const HomeScreen(),
    );
  }
}

class _InstagramScrollBehavior extends MaterialScrollBehavior {
  const _InstagramScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics();
  }

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
