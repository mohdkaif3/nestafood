import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../checkout/pages/checkout_page.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import '../bloc/cart_state.dart';
import '../widgets/empty_cart_widget.dart';
import '../widgets/cart_items_list.dart';
import '../widgets/loading_widget.dart';
import '../widgets/price_breakdown_widget.dart';
import '../widgets/checkout_button.dart';
// Assuming you have this import for the Restaurant model
import '../../../data/models/restaurant_model.dart';

class CartPage extends StatelessWidget {
  // 1. Add required Restaurant parameter
  final Restaurant restaurant;
  const CartPage({super.key, required this.restaurant}); // 2. Update constructor

  @override
  Widget build(BuildContext context) {
    Future.microtask(() => context.read<CartBloc>().add(LoadCart()));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              if (state is CartLoaded && state.items.isNotEmpty) {
                return IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () {
                    _showClearCartDialog(context);
                  },
                  tooltip: 'Clear Cart',
                );
              }
              return const SizedBox();
            },
          ),
        ],
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return const LoadingWidget();
          } else if (state is CartError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<CartBloc>().add(LoadCart());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is CartLoaded && state.items.isEmpty) {
            return const EmptyCartWidget();
          } else if (state is CartLoaded) {
            return Column(
              children: [
                Expanded(
                  child: CartItemsList(items: state.items),
                ),
                PriceBreakdownWidget(
                  subtotal: state.subtotal,
                  deliveryFee: state.deliveryFee,
                  taxAmount: state.taxAmount,
                  discountAmount: state.discountAmount,
                  grandTotal: state.grandTotal,
                ),
                CheckoutButton(
                  totalAmount: state.grandTotal,
                  onPressed: () {
                    // Handle checkout logic
                    _proceedToCheckout(context, state);
                  },
                ),
              ],
            );
          }
          return const LoadingWidget();
        },
      ),
    );
  }

  void _proceedToCheckout(BuildContext context, CartLoaded state) {
    Navigator.push(
      context,
      MaterialPageRoute(
        // 3. Pass the restaurant object here
        builder: (context) => CheckoutPage(restaurant: restaurant),
      ),
    );
  }
// ... rest of the methods ...
  void _showClearCartDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Cart'),
        content: const Text('Are you sure you want to clear your cart?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<CartBloc>().add(ClearCart());
              Navigator.pop(context);
            },
            child: const Text(
              'Clear',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}