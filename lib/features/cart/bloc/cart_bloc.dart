import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../../../data/models/cart_item_model.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddItemToCart>(_onAddItemToCart);
    on<RemoveItemFromCart>(_onRemoveItemFromCart);
    on<UpdateCartItemQuantity>(_onUpdateCartItemQuantity);
    on<ClearCart>(_onClearCart);
    on<ApplyPromoCode>(_onApplyPromoCode);
  }

  void _onLoadCart(LoadCart event, Emitter<CartState> emit) async {
    emit(CartLoading());
    // In a real app, you might load cart from local storage or backend
    await Future.delayed(const Duration(milliseconds: 500));
    emit(const CartLoaded(items: [], totalAmount: 0.0));
  }

  void _onAddItemToCart(AddItemToCart event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      final existingItems = List<CartItem>.from(currentState.items);

      final existingItemIndex = existingItems.indexWhere(
              (item) => item.menuItem.id == event.menuItem.id
      );

      if (existingItemIndex >= 0) {
        // Update quantity if item exists
        existingItems[existingItemIndex] = CartItem(
          menuItem: event.menuItem,
          quantity: existingItems[existingItemIndex].quantity + event.quantity,
        );
      } else {
        // Add new item
        existingItems.add(CartItem(
          menuItem: event.menuItem,
          quantity: event.quantity,
        ));
      }

      final newState = currentState.copyWith(items: existingItems);
      emit(newState);
    }
  }

  void _onRemoveItemFromCart(RemoveItemFromCart event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      final updatedItems = currentState.items.where(
              (item) => item.menuItem.id != event.menuItemId
      ).toList();

      final newState = currentState.copyWith(items: updatedItems);
      emit(newState);
    }
  }

  void _onUpdateCartItemQuantity(UpdateCartItemQuantity event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      final updatedItems = currentState.items.map((item) {
        if (item.menuItem.id == event.menuItemId) {
          return CartItem(
            menuItem: item.menuItem,
            quantity: event.newQuantity,
          );
        }
        return item;
      }).toList();

      final newState = currentState.copyWith(items: updatedItems);
      emit(newState);
    }
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      final newState = currentState.copyWith(items: []);
      emit(newState);
    }
  }

  void _onApplyPromoCode(ApplyPromoCode event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      // Simple promo code logic - in real app, validate with backend
      double discount = 0.0;
      if (event.promoCode.toUpperCase() == 'WELCOME10') {
        discount = currentState.subtotal * 0.1; // 10% discount
      }

      final newState = currentState.copyWith(
        promoCode: event.promoCode,
        discountAmount: discount,
      );
      emit(newState);
    }
  }
}