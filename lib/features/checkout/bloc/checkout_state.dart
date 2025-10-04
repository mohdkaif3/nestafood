import 'package:equatable/equatable.dart';

class CheckoutState extends Equatable {
  final String deliveryAddress;
  final String deliveryInstructions;
  final String paymentMethod;
  final String promoCode;
  final double discountAmount;
  final String customerName;
  final String customerPhone;
  final String customerEmail;
  final bool isLoading;
  final String error;
  final bool isValid;
  final Map<String, String> validationErrors;
  final String orderId;
  final bool orderPlaced;

  const CheckoutState({
    this.deliveryAddress = '',
    this.deliveryInstructions = '',
    this.paymentMethod = '',
    this.promoCode = '',
    this.discountAmount = 0.0,
    this.customerName = '',
    this.customerPhone = '',
    this.customerEmail = '',
    this.isLoading = false,
    this.error = '',
    this.isValid = false,
    this.validationErrors = const {},
    this.orderId = '',
    this.orderPlaced = false,
  });

  bool get hasValidationErrors => validationErrors.isNotEmpty;

  CheckoutState copyWith({
    String? deliveryAddress,
    String? deliveryInstructions,
    String? paymentMethod,
    String? promoCode,
    double? discountAmount,
    String? customerName,
    String? customerPhone,
    String? customerEmail,
    bool? isLoading,
    String? error,
    bool? isValid,
    Map<String, String>? validationErrors,
    String? orderId,
    bool? orderPlaced,
  }) {
    return CheckoutState(
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      deliveryInstructions: deliveryInstructions ?? this.deliveryInstructions,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      promoCode: promoCode ?? this.promoCode,
      discountAmount: discountAmount ?? this.discountAmount,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      customerEmail: customerEmail ?? this.customerEmail,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isValid: isValid ?? this.isValid,
      validationErrors: validationErrors ?? this.validationErrors,
      orderId: orderId ?? this.orderId,
      orderPlaced: orderPlaced ?? this.orderPlaced,
    );
  }

  @override
  List<Object> get props => [
    deliveryAddress,
    deliveryInstructions,
    paymentMethod,
    promoCode,
    discountAmount,
    customerName,
    customerPhone,
    customerEmail,
    isLoading,
    error,
    isValid,
    validationErrors,
    orderId,
    orderPlaced,
  ];
}