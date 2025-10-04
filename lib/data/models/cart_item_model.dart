import 'menu_item_model.dart';

class CartItem {
  final MenuItem menuItem;
  int quantity;
  final String specialInstructions;

  CartItem({
    required this.menuItem,
    required this.quantity,
    this.specialInstructions = '',
  });

  double get totalPrice => menuItem.price * quantity;
}