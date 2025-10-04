import 'package:equatable/equatable.dart';
import '../../../../data/models/menu_item_model.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class AddItemToCart extends CartEvent {
  final MenuItem menuItem;
  final int quantity;

  const AddItemToCart({required this.menuItem, this.quantity = 1});

  @override
  List<Object> get props => [menuItem, quantity];
}

class RemoveItemFromCart extends CartEvent {
  final String menuItemId;

  const RemoveItemFromCart({required this.menuItemId});

  @override
  List<Object> get props => [menuItemId];
}

class UpdateCartItemQuantity extends CartEvent {
  final String menuItemId;
  final int newQuantity;

  const UpdateCartItemQuantity({required this.menuItemId, required this.newQuantity});

  @override
  List<Object> get props => [menuItemId, newQuantity];
}

class ClearCart extends CartEvent {}

class LoadCart extends CartEvent {}

class ApplyPromoCode extends CartEvent {
  final String promoCode;

  const ApplyPromoCode({required this.promoCode});

  @override
  List<Object> get props => [promoCode];
}