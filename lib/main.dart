import 'package:flutter/material.dart';
import 'package:h1d023097_tugas7/pages/about_page.dart';
import 'package:h1d023097_tugas7/pages/auth_check_page.dart';
import 'package:h1d023097_tugas7/pages/home_page.dart';
import 'package:h1d023097_tugas7/pages/login_page.dart';
import 'package:h1d023097_tugas7/pages/settings_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas 7',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const AuthCheckPage(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/about': (context) => const AboutPage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}
