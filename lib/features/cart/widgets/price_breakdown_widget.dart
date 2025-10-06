import 'package:flutter/material.dart';
import '../../../../data/models/cart_item_model.dart';

class PriceBreakdownWidget extends StatelessWidget {
  final double subtotal;
  final double deliveryFee;
  final double taxAmount;
  final double discountAmount;
  final double grandTotal;

  const PriceBreakdownWidget({
    super.key,
    required this.subtotal,
    required this.deliveryFee,
    required this.taxAmount,
    required this.discountAmount,
    required this.grandTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildPriceRow('Subtotal', subtotal),
          _buildPriceRow('Delivery Fee', deliveryFee),
          _buildPriceRow('Tax', taxAmount),
          if (discountAmount > 0) _buildPriceRow('Discount', -discountAmount),
          const Divider(),
          _buildPriceRow('Total', grandTotal, isTotal: true),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: amount < 0 ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}