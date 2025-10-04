import 'package:flutter/material.dart';
import '../../../../data/models/order_model.dart';
import '../widgets/order_success_animation.dart';
import '../widgets/order_details_card.dart';
import '../widgets/delivery_estimation_widget.dart';
import '../widgets/action_buttons.dart';

class OrderConfirmationPage extends StatelessWidget {
  final Order order;

  const OrderConfirmationPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Confirmed'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const OrderSuccessAnimation(),
            const SizedBox(height: 24),
            OrderDetailsCard(order: order),
            DeliveryEstimationWidget(order: order),
            ActionButtons(
              onTrackOrder: () => _trackOrder(context),
              onContinueShopping: () => _goToHome(context),
            ),
          ],
        ),
      ),
    );
  }

  void _trackOrder(BuildContext context) {
    // TODO: Implement detailed order tracking
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening order tracker...')),
    );
  }

  void _goToHome(BuildContext context) {
    // Navigate back to home and clear all previous routes
    Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
  }
}