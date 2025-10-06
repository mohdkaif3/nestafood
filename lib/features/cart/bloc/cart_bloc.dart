import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../../../data/models/cart_item_model.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  // Add this line - declare the cart items storage
  List<CartItem> _cartItems = [];

  CartBloc() : super(CartLoaded(items: [])) {
    on<LoadCart>(_onLoadCart);
    on<AddItemToCart>(_onAddItemToCart);
    on<RemoveItemFromCart>(_onRemoveItemFromCart);
    on<UpdateCartItemQuantity>(_onUpdateCartItemQuantity);
    on<ClearCart>(_onClearCart);
    on<ApplyPromoCode>(_onApplyPromoCode);
  }

  Future<List<CartItem>> _loadCartItems() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _cartItems; // Now this will work
  }

  void _onLoadCart(LoadCart event, Emitter<CartState> emit) async {
    emit(CartLoading());
    try {
      final List<CartItem> cartItems = await _loadCartItems();
      emit(CartLoaded(items: cartItems));
    } catch (e) {
      emit(CartError(message: 'Failed to load cart: $e'));
    }
  }

  void _onAddItemToCart(AddItemToCart event, Emitter<CartState> emit) {
    final currentItems = state is CartLoaded
        ? List<CartItem>.from((state as CartLoaded).items)
        : <CartItem>[];

    final existingItemIndex = currentItems.indexWhere(
            (item) => item.menuItem.id == event.menuItem.id
    );

    if (existingItemIndex >= 0) {
      currentItems[existingItemIndex] = CartItem(
        menuItem: event.menuItem,
        quantity: currentItems[existingItemIndex].quantity + event.quantity,
      );
    } else {
      currentItems.add(CartItem(
        menuItem: event.menuItem,
        quantity: event.quantity,
      ));
    }

    _cartItems = currentItems; // Update the stored items
    emit(CartLoaded(items: currentItems));
  }

  void _onRemoveItemFromCart(RemoveItemFromCart event, Emitter<CartState> emit) {
    final currentItems = state is CartLoaded
        ? List<CartItem>.from((state as CartLoaded).items)
        : <CartItem>[];

    final updatedItems = currentItems.where(
            (item) => item.menuItem.id != event.menuItemId
    ).toList();

    _cartItems = updatedItems; // Update stored items
    emit(CartLoaded(items: updatedItems));
  }

  void _onUpdateCartItemQuantity(UpdateCartItemQuantity event, Emitter<CartState> emit) {
    final currentItems = state is CartLoaded
        ? List<CartItem>.from((state as CartLoaded).items)
        : <CartItem>[];

    final updatedItems = currentItems.map((item) {
      if (item.menuItem.id == event.menuItemId) {
        return CartItem(
          menuItem: item.menuItem,
          quantity: event.newQuantity,
        );
      }
      return item;
    }).where((item) => item.quantity > 0).toList();

    _cartItems = updatedItems; // Update stored items
    emit(CartLoaded(items: updatedItems));
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    _cartItems = []; // Clear stored items
    emit(CartLoaded(items: []));
  }

  void _onApplyPromoCode(ApplyPromoCode event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      double discount = 0.0;
      if (event.promoCode.toUpperCase() == 'WELCOME10') {
        discount = currentState.subtotal * 0.1;
      }

      final newState = currentState.copyWith(
        promoCode: event.promoCode,
        discountAmount: discount,
      );
      emit(newState);
    }
  }
}