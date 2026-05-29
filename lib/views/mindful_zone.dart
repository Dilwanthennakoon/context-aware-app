import 'package:flutter/material.dart';
import '../models/mindful_zone.dart';

class MindfulZoneScreen extends StatelessWidget {
  final MindfulZone zone;
  const MindfulZoneScreen({super.key, required this.zone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(zone.name)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("You are in a Mindful Zone!"),
            Text(
                "Notifications are ${zone.notificationsEnabled ? "ON" : "OFF"}"),
          ],
        ),
      ),
    );
  }
}
