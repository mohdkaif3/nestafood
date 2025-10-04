import 'package:equatable/equatable.dart';

abstract class MenuEvent extends Equatable {
  const MenuEvent();

  @override
  List<Object> get props => [];
}

class LoadMenu extends MenuEvent {
  final String restaurantId;

  const LoadMenu(this.restaurantId);

  @override
  List<Object> get props => [restaurantId];
}

class SelectCategory extends MenuEvent {
  final String category;

  const SelectCategory(this.category);

  @override
  List<Object> get props => [category];
}

class AddToCart extends MenuEvent {
  final String menuItemId;
  final int quantity;

  const AddToCart({required this.menuItemId, this.quantity = 1});

  @override
  List<Object> get props => [menuItemId, quantity];
}

class UpdateCartItem extends MenuEvent {
  final String menuItemId;
  final int quantity;

  const UpdateCartItem({required this.menuItemId, required this.quantity});

  @override
  List<Object> get props => [menuItemId, quantity];
}

class SearchMenuItems extends MenuEvent {
  final String query;

  const SearchMenuItems(this.query);

  @override
  List<Object> get props => [query];
}