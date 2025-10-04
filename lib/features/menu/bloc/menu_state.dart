import 'package:equatable/equatable.dart';
import '../../../../data/models/menu_item_model.dart';
import '../../../../data/models/restaurant_model.dart';

abstract class MenuState extends Equatable {
  const MenuState();

  @override
  List<Object> get props => [];
}

class MenuInitial extends MenuState {}

class MenuLoading extends MenuState {}

class MenuLoaded extends MenuState {
  final Restaurant restaurant;
  final List<MenuItem> menuItems;
  final List<String> categories;
  final String selectedCategory;
  final List<MenuItem> filteredItems;
  final Map<String, int> cartItems;
  final String searchQuery;

  const MenuLoaded({
    required this.restaurant,
    required this.menuItems,
    required this.categories,
    required this.selectedCategory,
    required this.filteredItems,
    required this.cartItems,
    this.searchQuery = '',
  });

  int get cartItemCount => cartItems.values.fold(0, (sum, quantity) => sum + quantity);
  double get cartTotalAmount {
    return cartItems.entries.fold(0.0, (total, entry) {
      final item = menuItems.firstWhere((item) => item.id == entry.key);
      return total + (item.price * entry.value);
    });
  }

  MenuLoaded copyWith({
    Restaurant? restaurant,
    List<MenuItem>? menuItems,
    List<String>? categories,
    String? selectedCategory,
    List<MenuItem>? filteredItems,
    Map<String, int>? cartItems,
    String? searchQuery,
  }) {
    return MenuLoaded(
      restaurant: restaurant ?? this.restaurant,
      menuItems: menuItems ?? this.menuItems,
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      filteredItems: filteredItems ?? this.filteredItems,
      cartItems: cartItems ?? this.cartItems,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object> get props => [
    restaurant,
    menuItems,
    categories,
    selectedCategory,
    filteredItems,
    cartItems,
    searchQuery,
  ];
}

class MenuError extends MenuState {
  final String message;

  const MenuError({required this.message});

  @override
  List<Object> get props => [message];
}