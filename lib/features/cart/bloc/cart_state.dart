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
  final double totalAmount;
  final double deliveryFee;
  final double taxAmount;
  final String? promoCode;
  final double discountAmount;

  const CartLoaded({
    required this.items,
    required this.totalAmount,
    this.deliveryFee = 2.99,
    this.taxAmount = 0.0,
    this.promoCode,
    this.discountAmount = 0.0,
  });

  double get subtotal => items.fold(0.0, (sum, item) => sum + item.totalPrice);
  double get grandTotal => subtotal + deliveryFee + taxAmount - discountAmount;

  CartLoaded copyWith({
    List<CartItem>? items,
    double? totalAmount,
    double? deliveryFee,
    double? taxAmount,
    String? promoCode,
    double? discountAmount,
  }) {
    return CartLoaded(
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      taxAmount: taxAmount ?? this.taxAmount,
      promoCode: promoCode ?? this.promoCode,
      discountAmount: discountAmount ?? this.discountAmount,
    );
  }

  @override
  List<Object> get props => [items, totalAmount, deliveryFee, taxAmount, promoCode ?? '', discountAmount];
}

class CartError extends CartState {
  final String message;

  const CartError({required this.message});

  @override
  List<Object> get props => [message];
}