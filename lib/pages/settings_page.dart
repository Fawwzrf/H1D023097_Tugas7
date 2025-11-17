import 'package:flutter/material.dart';
import 'package:h1d023097_tugas7/widgets/side_menu.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      drawer: const SideMenu(),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Aktifkan Notifikasi'),
            value: _notificationsOn,
            onChanged: (bool value) {
              setState(() {
                _notificationsOn = value;
              });
            },
            secondary: const Icon(Icons.notifications_active),
          ),
          ListTile(
            leading: const Icon(Icons.account_circle),
            title: const Text('Ubah Profil'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.color_lens),
            title: const Text('Ubah Tema'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
