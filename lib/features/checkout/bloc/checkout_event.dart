import 'package:equatable/equatable.dart';

abstract class CheckoutEvent extends Equatable {
  const CheckoutEvent();

  @override
  List<Object> get props => [];
}

class LoadCheckout extends CheckoutEvent {
  const LoadCheckout();
}

class UpdateDeliveryAddress extends CheckoutEvent {
  final String address;

  const UpdateDeliveryAddress(this.address);

  @override
  List<Object> get props => [address];
}

class UpdateDeliveryInstructions extends CheckoutEvent {
  final String instructions;

  const UpdateDeliveryInstructions(this.instructions);

  @override
  List<Object> get props => [instructions];
}

class SelectPaymentMethod extends CheckoutEvent {
  final String paymentMethod;

  const SelectPaymentMethod(this.paymentMethod);

  @override
  List<Object> get props => [paymentMethod];
}

class ApplyPromoCode extends CheckoutEvent {
  final String promoCode;
  const ApplyPromoCode({required this.promoCode});

  @override
  List<Object> get props => [promoCode];
}


class ValidateCheckout extends CheckoutEvent {
  const ValidateCheckout();
}

class PlaceOrder extends CheckoutEvent {
  const PlaceOrder();
}

class UpdateContactInfo extends CheckoutEvent {
  final String name;
  final String phone;
  final String email;

  const UpdateContactInfo({
    required this.name,
    required this.phone,
    required this.email,
  });

  @override
  List<Object> get props => [name, phone, email];
}