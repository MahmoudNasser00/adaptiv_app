
import 'package:flutter/material.dart';

class FeatureData {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureData(this.icon, this.title, this.subtitle);
}

class FeatureCard extends StatelessWidget {
  final FeatureData data;

  const FeatureCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: const Color(0xFFE6E8F8),
              child: Icon(data.icon, color: const Color(0xFF2D2F6D)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(data.subtitle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
