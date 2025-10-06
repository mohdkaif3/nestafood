import 'package:flutter/material.dart';
import 'package:nestafood/features/checkout/pages/checkout_page.dart';
import '../../../../data/models/cart_item_model.dart';
import '../../../../data/models/restaurant_model.dart'; // Import Restaurant model

class CheckoutButton extends StatelessWidget {
  final List<CartItem>? items;
  final double? totalAmount;
  final VoidCallback? onPressed;
  final Restaurant? restaurant; // 1. Add optional restaurant parameter

  const CheckoutButton({
    super.key,
    this.items,
    this.totalAmount,
    this.onPressed,
    this.restaurant, // 2. Include in constructor
  }) : assert(items != null || totalAmount != null,
  'Either items or totalAmount must be provided');

  double get calculatedTotal {
    if (totalAmount != null) return totalAmount!;
    if (items != null) {
      return items!.fold(0.0, (sum, item) => sum + item.totalPrice);
    }
    return 0.0;
  }

  bool get hasItems {
    if (items != null) return items!.isNotEmpty;
    return calculatedTotal > 0;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Amount',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '\$${calculatedTotal.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Checkout button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: hasItems ? onPressed ?? () {
                // Navigate to checkout page
                _navigateToCheckout(context);
              } : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
              ),
              child: Text(
                'Proceed to Checkout',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          // Continue shopping button
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Continue Shopping'),
          ),
        ],
      ),
    );
  }

  void _navigateToCheckout(BuildContext context) {
    if (restaurant == null) {
      // Handle the case where the restaurant is missing, perhaps by showing an error or retrieving it.
      // For this fix, we assume the onPressed callback is usually used, but if not:
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cannot proceed to checkout: Restaurant information is missing.')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        // 3. Pass the restaurant object here
        builder: (context) => CheckoutPage(restaurant: restaurant!),
      ),
    );
  }
}