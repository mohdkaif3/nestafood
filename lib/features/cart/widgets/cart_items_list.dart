import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/models/cart_item_model.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';
import 'cart_item_tile.dart';

class CartItemsList extends StatelessWidget {
  final List<CartItem> items;

  const CartItemsList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = items[index];
        return CartItemTile(
          item: item,
          onQuantityChanged: (newQuantity) {
            if (newQuantity == 0) {
              context.read<CartBloc>().add(
                  RemoveItemFromCart(menuItemId: item.menuItem.id)
              );
            } else {
              context.read<CartBloc>().add(
                  UpdateCartItemQuantity(
                    menuItemId: item.menuItem.id,
                    newQuantity: newQuantity,
                  )
              );
            }
          },
          onRemove: () {
            context.read<CartBloc>().add(
                RemoveItemFromCart(menuItemId: item.menuItem.id)
            );
          },
        );
      },
    );
  }
}