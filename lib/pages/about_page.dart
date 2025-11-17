import 'package:flutter/material.dart';
import 'package:h1d023097_tugas7/widgets/side_menu.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      drawer: const SideMenu(),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Text(
            'Aplikasi ini dibuat untuk memenuhi Tugas 7.\n\nMenggunakan Navigasi Rute Bernama, Drawer modular, dan pengecekan Sesi Login.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
