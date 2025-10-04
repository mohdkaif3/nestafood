import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onTrackOrder;
  final VoidCallback onContinueShopping;

  const ActionButtons({
    super.key,
    required this.onTrackOrder,
    required this.onContinueShopping,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onTrackOrder,
              icon: const Icon(Icons.track_changes),
              label: const Text(
                'Track Your Order',
                style: TextStyle(fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onContinueShopping,
              child: const Text(
                'Continue Shopping',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildSupportSection(context),
        ],
      ),
    );
  }

  Widget _buildSupportSection(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Need help with your order?',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () => _contactSupport(context),
              child: const Text('Contact Support'),
            ),
            const SizedBox(width: 16),
            TextButton(
              onPressed: () => _viewReceipt(context),
              child: const Text('View Receipt'),
            ),
          ],
        ),
      ],
    );
  }

  void _contactSupport(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contact Support'),
        content: const Text('Call us at: 1-800-FOOD-APP\n\nWe\'re here to help with your order!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _viewReceipt(BuildContext context) {
    // TODO: Implement receipt viewing
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Receipt feature coming soon!')),
    );
  }
}