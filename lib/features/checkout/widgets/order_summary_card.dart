import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cart/bloc/cart_bloc.dart' as cart;

import '../../cart/bloc/cart_state.dart' as cart;
import '../bloc/checkout_bloc.dart';
import '../bloc/checkout_state.dart';
import '../../cart/bloc/cart_event.dart' hide ApplyPromoCode;
import '../bloc/checkout_event.dart';



class OrderSummaryCard extends StatelessWidget {
  const OrderSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<cart.CartBloc, cart.CartState>(
      builder: (context, cartState) {
        return BlocBuilder<CheckoutBloc, CheckoutState>(
          builder: (context, checkoutState) {
            if (cartState is! cart.CartLoaded || cartState.items.isEmpty) {
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No items in cart'),
                ),
              );
            }

            final items = cartState.items;
            final subtotal = items.fold(0.0, (sum, item) => sum + item.totalPrice);
            final deliveryFee = 2.99;
            final taxAmount = subtotal * 0.08;
            final discount = checkoutState.discountAmount;
            final grandTotal = subtotal + deliveryFee + taxAmount - discount;

            return Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Summary',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Text(
                                  item.menuItem.name,
                                  style: const TextStyle(fontSize: 14),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  'Qty: ${item.quantity}',
                                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  '\$${item.totalPrice.toStringAsFixed(2)}',
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.right,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const Divider(),
                    _buildSummaryRow('Subtotal', subtotal),
                    _buildSummaryRow('Delivery Fee', deliveryFee),
                    _buildSummaryRow('Tax (8%)', taxAmount),
                    if (discount > 0) _buildSummaryRow('Discount', -discount, isDiscount: true),
                    const Divider(),
                    _buildSummaryRow(
                      'Total',
                      grandTotal,
                      isTotal: true,
                    ),
                    const SizedBox(height: 16),
                    _buildPromoCodeField(context, checkoutState),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isTotal = false, bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isDiscount ? Colors.green : Colors.black,
            ),
          ),
          Text(
            isDiscount ?
            '-\$${amount.toStringAsFixed(2)}' :
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isDiscount ? Colors.green : (isTotal ? Colors.blue : Colors.black),
              fontSize: isTotal ? 16 : 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoCodeField(BuildContext context, CheckoutState state) {
    final TextEditingController promoController = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Promo Code',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: promoController,
                decoration: InputDecoration(
                  hintText: 'Enter promo code',
                  border: const OutlineInputBorder(),
                  suffixIcon: state.promoCode.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.check, color: Colors.green),
                    onPressed: null,
                  )
                      : null,
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {
                if (promoController.text.isNotEmpty) {
                  context.read<CheckoutBloc>().add(ApplyPromoCode( promoCode: 'hii')); // Now unambiguous
                }
              },


              child: const Text('Apply'),
            ),
          ],
        ),
        if (state.discountAmount > 0) ...[
          const SizedBox(height: 8),
          Text(
            'Promo code applied! \$${state.discountAmount.toStringAsFixed(2)} discount',
            style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
          ),
        ],
      ],
    );
  }
}