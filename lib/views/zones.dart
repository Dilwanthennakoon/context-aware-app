import 'package:flutter/material.dart';

class ZonesPage extends StatelessWidget {
  const ZonesPage({super.key});

  Widget buildZoneCard({
    required String name,
    required String type,
    required IconData icon,
    required Color color,
    required bool active,
  }) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.12),
          child: Icon(icon, color: color),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(type),
        trailing: Chip(
          label: Text(active ? 'Active' : 'Inactive'),
          backgroundColor:
              active ? Colors.green.shade100 : Colors.grey.shade200,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        buildZoneCard(
          name: 'Park',
          type: 'Mindful Mode',
          icon: Icons.park,
          color: Colors.green,
          active: true,
        ),
        buildZoneCard(
          name: 'Library',
          type: 'Silent Mode',
          icon: Icons.local_library,
          color: Colors.blue,
          active: false,
        ),
        buildZoneCard(
          name: 'Gym',
          type: 'Focus Mode',
          icon: Icons.fitness_center,
          color: Colors.orange,
          active: false,
        ),
        buildZoneCard(
          name: 'Home',
          type: 'Family Mode',
          icon: Icons.home,
          color: Colors.deepPurple,
          active: false,
        ),
        const SizedBox(height: 18),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add),
          label: const Text('Add New Zone'),
        ),
      ],
    );
  }
}
