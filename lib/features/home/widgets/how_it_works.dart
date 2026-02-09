
import 'package:flutter/material.dart';

class HowItWorks extends StatelessWidget {
  const HowItWorks({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('How It Works',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            SizedBox(height: 12),
            Text('1. Point your camera at sign language gestures.'),
            SizedBox(height: 6),
            Text('2. Press and hold the record button to capture signs.'),
            SizedBox(height: 6),
            Text('3. View the translation as text or listen to voice output.'),
            SizedBox(height: 6),
            Text('4. All translations are saved in your History for future reference.'),
          ],
        ),
      ),
    );
  }
}
