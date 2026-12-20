import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  runApp(const MagangInApp());
}

class MagangInApp extends StatelessWidget {
  const MagangInApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MagangIn',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFAF9FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF713DE3),
        ),
      ),
      home: const HomePage(),
    );
  }
}
