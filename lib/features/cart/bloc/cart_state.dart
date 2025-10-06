import 'package:equatable/equatable.dart';
import '../../../../data/models/cart_item_model.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;
  final double deliveryFee;
  final double taxRate;
  final String? promoCode;
  final double discountAmount;

  const CartLoaded({
    required this.items,
    this.deliveryFee = 2.99,
    this.taxRate = 0.08, // 8% tax
    this.promoCode,
    this.discountAmount = 0.0,
  });

  // Remove the redundant totalAmount field and use computed properties
  double get subtotal => items.fold(0.0, (sum, item) => sum + (item.menuItem.price * item.quantity));

  double get taxAmount => subtotal * taxRate;

  double get grandTotal => subtotal + deliveryFee + taxAmount - discountAmount;

  int get totalItemCount => items.fold(0, (sum, item) => sum + item.quantity);

  CartLoaded copyWith({
    List<CartItem>? items,
    double? deliveryFee,
    double? taxRate,
    String? promoCode,
    double? discountAmount,
  }) {
    return CartLoaded(
      items: items ?? this.items,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      taxRate: taxRate ?? this.taxRate,
      promoCode: promoCode ?? this.promoCode,
      discountAmount: discountAmount ?? this.discountAmount,
    );
  }

  @override
  List<Object> get props => [items, deliveryFee, taxRate, promoCode ?? '', discountAmount];
}

class CartError extends CartState {
  final String message;

  const CartError({required this.message});

  @override
  List<Object> get props => [message];
}