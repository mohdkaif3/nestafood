import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/models/menu_item_model.dart';
import '../../../../data/models/restaurant_model.dart';
import '../../../../data/repositories/restaurant_repository.dart';
import 'menu_event.dart';
import 'menu_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final RestaurantRepository restaurantRepository;

  MenuBloc({required this.restaurantRepository}) : super(MenuInitial()) {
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

      // Add validation for empty data


      // Extract unique categories
      final categories = menuItems.map((item) => item.category).toSet().toList();
      final defaultCategory = categories.isNotEmpty ? categories.first : '';

      emit(MenuLoaded(
        restaurant: restaurant,
        menuItems: menuItems,
        categories: categories,
        selectedCategory: defaultCategory,
        filteredItems: _filterItemsByCategory(menuItems, defaultCategory),
        cartItems: {},
      ));
    } catch (e) {
      // More specific error handling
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

  void _onAddToCart(AddToCart event, Emitter<MenuState> emit) {
    if (state is MenuLoaded) {
      final currentState = state as MenuLoaded;
      final updatedCartItems = Map<String, int>.from(currentState.cartItems);

      updatedCartItems.update(
        event.menuItemId,
            (quantity) => quantity + event.quantity,
        ifAbsent: () => event.quantity,
      );

      emit(currentState.copyWith(cartItems: updatedCartItems));
    }
  }

  void _onUpdateCartItem(UpdateCartItem event, Emitter<MenuState> emit) {
    if (state is MenuLoaded) {
      final currentState = state as MenuLoaded;
      final updatedCartItems = Map<String, int>.from(currentState.cartItems);

      if (event.quantity <= 0) {
        updatedCartItems.remove(event.menuItemId);
      } else {
        updatedCartItems[event.menuItemId] = event.quantity;
      }

      emit(currentState.copyWith(cartItems: updatedCartItems));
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