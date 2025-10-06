import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/models/menu_item_model.dart';
import '../../../../data/models/restaurant_model.dart';
import '../../../../data/repositories/restaurant_repository.dart';
import '../../cart/bloc/cart_bloc.dart';
import '../../cart/bloc/cart_event.dart';
import 'menu_event.dart';
import 'menu_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final RestaurantRepository restaurantRepository;
  final CartBloc cartBloc; // Add CartBloc as a dependency

  MenuBloc({
    required this.restaurantRepository,
    required this.cartBloc, // Require CartBloc in constructor
  }) : super(MenuInitial()) {
    on<LoadMenu>(_onLoadMenu);
    on<SelectCategory>(_onSelectCategory);
    on<AddToCart>(_onAddToCart);
    on<UpdateCartItem>(_onUpdateCartItem);
    on<SearchMenuItems>(_onSearchMenuItems);
  }

  void _onLoadMenu(LoadMenu event, Emitter<MenuState> emit) async {
    emit(MenuLoading());
    try {
      final restaurant = await restaurantRepository.getRestaurantById(event.restaurantId);
      final menuItems = await restaurantRepository.getMenuByRestaurant(event.restaurantId);

      final categories = menuItems.map((item) => item.category).toSet().toList();
      final defaultCategory = categories.isNotEmpty ? categories.first : '';

      emit(MenuLoaded(
        restaurant: restaurant,
        menuItems: menuItems,
        categories: categories,
        cartItems: {},
        selectedCategory: defaultCategory,
        filteredItems: _filterItemsByCategory(menuItems, defaultCategory),
        // Remove cartItems from MenuLoaded since CartBloc will handle it
      ));
    } catch (e) {
      final errorMessage = e is SocketException
          ? 'No internet connection'
          : 'Failed to load menu: ${e.toString()}';
      emit(MenuError(message: errorMessage));
    }
  }

  void _onSelectCategory(SelectCategory event, Emitter<MenuState> emit) {
    if (state is MenuLoaded) {
      final currentState = state as MenuLoaded;
      final filteredItems = _filterItemsByCategory(currentState.menuItems, event.category);
      emit(currentState.copyWith(
        selectedCategory: event.category,
        filteredItems: filteredItems,
      ));
    }
  }

  // Add this method inside your MenuBloc class
  MenuItem _findMenuItemById(String menuItemId) {
    if (state is MenuLoaded) {
      final currentState = state as MenuLoaded;
      return currentState.menuItems.firstWhere(
            (item) => item.id == menuItemId,
        orElse: () => throw Exception('MenuItem not found with id: $menuItemId'),
      );
    }
    throw Exception('Menu not loaded');
  }

  // Fixed _onAddToCart method - uses cartBloc instance directly
  void _onAddToCart(AddToCart event, Emitter<MenuState> emit) {
    if (state is MenuLoaded) {
      final currentState = state as MenuLoaded;

      try {
        final menuItem = _findMenuItemById(event.menuItemId);

        // Dispatch to CartBloc using the instance we have
        cartBloc.add(AddItemToCart(
          menuItem: menuItem,
          quantity: event.quantity,
        ));

        // Just emit the current state without cart data
        emit(currentState.copyWith());
      } catch (e) {
        // Handle error - menu item not found
        print('Error adding to cart: $e');
        emit(currentState.copyWith());
      }
    }
  }

  void _onUpdateCartItem(UpdateCartItem event, Emitter<MenuState> emit) {
    if (state is MenuLoaded) {
      final currentState = state as MenuLoaded;

      try {
        final menuItem = _findMenuItemById(event.menuItemId);

        // Update cart through CartBloc
        if (event.quantity <= 0) {
          cartBloc.add(RemoveItemFromCart(menuItemId: event.menuItemId));
        } else {
          cartBloc.add(UpdateCartItemQuantity(
            menuItemId: event.menuItemId,
            newQuantity: event.quantity,
          ));
        }

        emit(currentState.copyWith());
      } catch (e) {
        print('Error updating cart item: $e');
        emit(currentState.copyWith());
      }
    }
  }

  void _onSearchMenuItems(SearchMenuItems event, Emitter<MenuState> emit) {
    if (state is MenuLoaded) {
      final currentState = state as MenuLoaded;
      List<MenuItem> filteredItems;

      if (event.query.isEmpty) {
        filteredItems = _filterItemsByCategory(currentState.menuItems, currentState.selectedCategory);
      } else {
        filteredItems = currentState.menuItems
            .where((item) => item.name.toLowerCase().contains(event.query.toLowerCase()))
            .toList();
      }

      emit(currentState.copyWith(
        filteredItems: filteredItems,
        searchQuery: event.query,
      ));
    }
  }

  List<MenuItem> _filterItemsByCategory(List<MenuItem> items, String category) {
    return items.where((item) => item.category == category).toList();
  }
}