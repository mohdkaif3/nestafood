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
final Map<String, int> cartItems;
final List<MenuItem> filteredItems;
final String searchQuery;

const MenuLoaded({
required this.restaurant,
required this.menuItems,
required this.categories,
  required this.cartItems,
required this.selectedCategory,
required this.filteredItems,
this.searchQuery = '',
});
int get cartItemCount => cartItems.values.fold(0, (sum, quantity) => sum + quantity);

double get cartTotalAmount {
  return cartItems.entries.fold(0.0, (total, entry) {
    try {
      final menuItem = menuItems.firstWhere((item) => item.id == entry.key);
      return total + (menuItem.price * entry.value);
    } catch (e) {
      return total; // Skip if menu item not found
    }
  });
}
@override
List<Object> get props => [
  restaurant,
  menuItems,
  categories,
  cartItems,
  selectedCategory,
  filteredItems,
  searchQuery,
];

MenuLoaded copyWith({
  Restaurant? restaurant,
  List<MenuItem>? menuItems,
  List<String>? categories,
  String? selectedCategory,
  List<MenuItem>? filteredItems,
  String? searchQuery,
}) {
  return MenuLoaded(
    restaurant: restaurant ?? this.restaurant,
    menuItems: menuItems ?? this.menuItems,
    categories: categories ?? this.categories,
    cartItems: cartItems ?? this.cartItems,
    selectedCategory: selectedCategory ?? this.selectedCategory,
    filteredItems: filteredItems ?? this.filteredItems,
    searchQuery: searchQuery ?? this.searchQuery,
  );
}
}
class MenuError extends MenuState {
  final String message;

  const MenuError({required this.message});

  @override
  List<Object> get props => [message];
}