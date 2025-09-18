import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// Page gamification : défis et badges.
class ChallengePage extends StatelessWidget {
  const ChallengePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Défis')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset('assets/lottie/award.json', height: 150),
            const SizedBox(height: 20),
            const Text(
              'Défi du mois : lis 5 livres !',
              style: TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Progrès enregistré !')),
              ),
              child: const Text('Marquer comme terminé'),
            ),
          ],
        ),
      ),
    );
  }
}
