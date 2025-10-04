import 'restaurant_model.dart';
import 'cart_item_model.dart';

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  readyForPickup,
  onTheWay,
  delivered,
  cancelled
}

class Order {
  final String id;
  final Restaurant restaurant;
  final List<CartItem> items;
  final double totalAmount;
  final String deliveryAddress;
  final DateTime orderTime;
  final OrderStatus status;
  final String paymentMethod;
  final String customerName;
  final String customerPhone;
  final String? specialInstructions;
  final double deliveryFee;
  final double taxAmount;
  final double? discountAmount;

  Order({
    required this.id,
    required this.restaurant,
    required this.items,
    required this.totalAmount,
    required this.deliveryAddress,
    required this.orderTime,
    required this.status,
    required this.paymentMethod,
    required this.customerName,
    required this.customerPhone,
    this.specialInstructions,
    required this.deliveryFee,
    required this.taxAmount,
    this.discountAmount,
  });

  // CopyWith method for immutability
  Order copyWith({
    String? id,
    Restaurant? restaurant,
    List<CartItem>? items,
    double? totalAmount,
    String? deliveryAddress,
    DateTime? orderTime,
    OrderStatus? status,
    String? paymentMethod,
    String? customerName,
    String? customerPhone,
    String? specialInstructions,
    double? deliveryFee,
    double? taxAmount,
    double? discountAmount,
  }) {
    return Order(
      id: id ?? this.id,
      restaurant: restaurant ?? this.restaurant,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      orderTime: orderTime ?? this.orderTime,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      specialInstructions: specialInstructions ?? this.specialInstructions,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      taxAmount: taxAmount ?? this.taxAmount,
      discountAmount: discountAmount ?? this.discountAmount,
    );
  }

  // Helper getters
  double get subtotal => items.fold(0.0, (sum, item) => sum + item.totalPrice);

  String get formattedOrderTime {
    return '${orderTime.hour}:${orderTime.minute.toString().padLeft(2, '0')}';
  }

  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.readyForPickup:
        return 'Ready for Pickup';
      case OrderStatus.onTheWay:
        return 'On the Way';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Order &&
              runtimeType == other.runtimeType &&
              id == other.id;

  @override
  int get hashCode => id.hashCode;
}