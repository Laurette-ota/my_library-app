import 'package:flutter/material.dart';

/// Widget réutilisable pour une slide.
class OnboardingContent extends StatelessWidget {
  final OnboardingContentModel content;
  const OnboardingContent({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: content.gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(content.imagePath, height: 250),
            const SizedBox(height: 40),
            Text(content.title,
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            const SizedBox(height: 16),
            Text(content.description,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}

class OnboardingContentModel {
  final List<Color> gradient;
  final String title;
  final String description;
  final String imagePath;

  OnboardingContentModel({
    required this.gradient,
    required this.title,
    required this.description,
    required this.imagePath,
  });
}
