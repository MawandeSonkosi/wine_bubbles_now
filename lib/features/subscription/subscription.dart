// features/subscription/subscription_screen.dart
import 'package:flutter/material.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upgrade to Premium'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Premium Membership Benefits',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildFeatureTile('Exclusive wine selections'),
            _buildFeatureTile('Priority booking'),
            _buildFeatureTile('Sommelier consultations'),
            const Spacer(),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Subscribe Now'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureTile(String feature) {
    return ListTile(
      leading: const Icon(Icons.check_circle, color: Colors.green),
      title: Text(feature),
    );
  }
}