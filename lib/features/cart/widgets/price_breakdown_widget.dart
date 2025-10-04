import 'package:flutter/material.dart';
import '../../../../data/models/cart_item_model.dart';

class PriceBreakdownWidget extends StatelessWidget {
  final List<CartItem> items;

  const PriceBreakdownWidget({super.key, required this.items});

  double get subtotal => items.fold(0.0, (sum, item) => sum + item.totalPrice);
  double get deliveryFee => 2.99;
  double get taxAmount => subtotal * 0.08; // 8% tax
  double get grandTotal => subtotal + deliveryFee + taxAmount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildPriceRow('Subtotal', subtotal, context),
          _buildPriceRow('Delivery Fee', deliveryFee, context),
          _buildPriceRow('Tax (8%)', taxAmount, context),
          const Divider(),
          _buildPriceRow(
            'Total',
            grandTotal,
            context,
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount, BuildContext context, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black : Colors.grey[600],
            ),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Theme.of(context).primaryColor : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}