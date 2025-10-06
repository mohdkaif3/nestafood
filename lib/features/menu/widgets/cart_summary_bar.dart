import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cart/bloc/cart_bloc.dart';
import '../../cart/bloc/cart_state.dart';
import '../../cart/pages/cart_page.dart';
import '../bloc/menu_bloc.dart';
import '../bloc/menu_state.dart';
// **[IMPORTANT]** You must also import the Restaurant model if you don't have it here
// import '../../../data/models/restaurant_model.dart';

class CartSummaryBar extends StatelessWidget {
  const CartSummaryBar({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Combine BlocBuilders to get both Cart and Menu state
    return BlocBuilder<CartBloc, CartState>(
      builder: (cartContext, cartState) {
        if (cartState is! CartLoaded || cartState.items.isEmpty) {
          return const SizedBox();
        }

        return BlocBuilder<MenuBloc, MenuState>(
          builder: (menuContext, menuState) {
            // Check if MenuState has the restaurant info
            // **[ASSUMPTION]** MenuLoaded is the state with the restaurant data
            if (menuState is! MenuLoaded) {
              // If restaurant data isn't loaded, you might show a placeholder
              // or prevent navigation. For now, we'll return an empty box
              // if restaurant is essential for the cart page.
              // A better approach might be to ensure MenuBloc loads first.
              return const SizedBox();
            }

            // The rest of the CartSummaryBar UI
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Row(
                children: [
                  // Cart icon with badge
                  Stack(
                    children: [
                      Icon(Icons.shopping_cart, color: Theme.of(context).primaryColor, size: 24),
                      if (cartState.totalItemCount > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Text(
                              cartState.totalItemCount.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 12),

                  // Cart details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${cartState.totalItemCount} item${cartState.totalItemCount > 1 ? 's' : ''} in cart',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '\$${cartState.grandTotal.toStringAsFixed(2)} total',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // View cart button
                  ElevatedButton(
                    onPressed: () {
                      // Navigate to cart page
                      // Pass the restaurant from the MenuBloc state
                      _navigateToCart(context, menuState.restaurant);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('View Cart'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // Modified navigation method to accept the Restaurant object
  void _navigateToCart(BuildContext context, dynamic restaurant) {
    // We use dynamic here because we don't have the Restaurant model import,
    // but in a real app, you'd use 'Restaurant restaurant' as the parameter type.
    Navigator.push(
      context,
      MaterialPageRoute(
        // Pass the required restaurant to CartPage
        builder: (context) => CartPage(restaurant: restaurant),
      ),
    );
  }
}