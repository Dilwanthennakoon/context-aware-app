import 'package:flutter/material.dart';
import '../services/context_service.dart';
import '../services/notification_service.dart';
import 'mindful_zone.dart';

class HomeScreen extends StatelessWidget {
  final ContextService contextService = ContextService();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentZone = contextService.getCurrentZone();

    return Scaffold(
      appBar: AppBar(title: const Text("Context-Aware App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Current Zone: ${currentZone.name}"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                showNotification("Mindful Zone", "Put your phone away!");
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => MindfulZoneScreen(zone: currentZone)),
                );
              },
              child: const Text("Enter Mindful Zone"),
            ),
          ],
        ),
      ),
    );
  }
}
