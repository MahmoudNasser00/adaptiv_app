
import 'package:flutter/material.dart';
import 'feature_card.dart';
import 'how_it_works.dart';

class HomeContent extends StatelessWidget {
  final bool isGrid;
  final int crossAxisCount;

  const HomeContent({
    super.key,
    required this.isGrid,
    this.crossAxisCount = 1,
  });

  @override
  Widget build(BuildContext context) {
    final features = const [
      FeatureData(Icons.camera_alt_outlined, 'Capture Signs',
          'Use your camera to capture sign language in real-time.'),
      FeatureData(Icons.text_fields_outlined, 'Text Translation',
          'Convert signs to readable text instantly.'),
      FeatureData(Icons.volume_up_outlined, 'Voice Output',
          'Listen to spoken translations for better communication.'),
    ];

    return Column(
      children: [
        Text('SignSight',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF2D2F6D))),
        const SizedBox(height: 8),
        const Text(
          'Breaking communication barriers with real-time sign language translation',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.camera_alt),
          label: const Text('Start Translating'),
        ),
        const SizedBox(height: 24),

        if (isGrid)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: features.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 3,
            ),
            itemBuilder: (_, i) => FeatureCard(data: features[i]),
          )
        else
          Column(
            children: features
                .map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: FeatureCard(data: e),
                    ))
                .toList(),
          ),

        const SizedBox(height: 24),
        const HowItWorks(),
      ],
    );
  }
}
