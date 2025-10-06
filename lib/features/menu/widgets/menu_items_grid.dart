import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/menu_bloc.dart';
import '../bloc/menu_event.dart';
import '../bloc/menu_state.dart';
import 'menu_item_card.dart';

class MenuItemsGrid extends StatelessWidget {
  final String restaurantId;

  const MenuItemsGrid({super.key, required this.restaurantId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuBloc, MenuState>(
      builder: (context, state) {
        if (state is MenuLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is MenuError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  state.message,
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    // Retry loading menu
                    context.read<MenuBloc>().add(LoadMenu(restaurantId));
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        } else if (state is MenuLoaded) {
          if (state.filteredItems.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No items found',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Try a different category or search term',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            child: GridView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              itemCount: state.filteredItems.length,
              itemBuilder: (context, index) {
                final menuItem = state.filteredItems[index];
                final cartQuantity = state.cartItems[menuItem.id] ?? 0;

                return MenuItemCard(
                  menuItem: menuItem,
                  cartQuantity: cartQuantity,
                  onAddToCart: () {
                    context.read<MenuBloc>().add(
                      AddToCart(menuItemId: menuItem.id, quantity: 1),
                    );
                  },
                  onUpdateCart: (newQuantity) {
                    context.read<MenuBloc>().add(
                      UpdateCartItem(menuItemId: menuItem.id, quantity: newQuantity),
                    );
                  },
                );
              },
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}