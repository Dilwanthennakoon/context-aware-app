import 'package:flutter/material.dart';
import 'login.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() {
    return _SettingsPageState();
  }
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifications = true;
  bool grayscale = false;
  bool focusReminders = true;

  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) {
          return const LoginPage();
        },
      ),
      (route) {
        return false;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const Text(
          'Preferences',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),
        SwitchListTile(
          value: notifications,
          title: const Text('Enable Notifications'),
          subtitle: const Text('Show reminders in mindful zones'),
          activeColor: Colors.deepPurple,
          onChanged: (value) {
            setState(() {
              notifications = value;
            });
          },
        ),
        SwitchListTile(
          value: grayscale,
          title: const Text('Grayscale Mode'),
          subtitle: const Text('Reduce visual attraction during focus time'),
          activeColor: Colors.deepPurple,
          onChanged: (value) {
            setState(() {
              grayscale = value;
            });
          },
        ),
        SwitchListTile(
          value: focusReminders,
          title: const Text('Focus Reminders'),
          subtitle: const Text('Receive prompts when entering mindful zones'),
          activeColor: Colors.deepPurple,
          onChanged: (value) {
            setState(() {
              focusReminders = value;
            });
          },
        ),
        const SizedBox(height: 26),
        ElevatedButton.icon(
          onPressed: logout,
          icon: const Icon(Icons.logout),
          label: const Text('Logout'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
          ),
        ),
      ],
    );
  }
}
