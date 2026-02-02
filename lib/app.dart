import 'package:flutter/material.dart';
import 'package:kometsu/pages/home.dart';
import 'package:kometsu/pages/welcome.dart';

class MyApp extends StatelessWidget {
  final bool seen;

  const MyApp({required this.seen, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: seen ? const HomePage() : const WelcomePage(),
    );
  }
}