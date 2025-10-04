import 'package:flutter_bloc/flutter_bloc.dart';
import 'checkout_event.dart';
import 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc() : super(const CheckoutState()) {
    on<LoadCheckout>(_onLoadCheckout);
    on<UpdateDeliveryAddress>(_onUpdateDeliveryAddress);
    on<UpdateDeliveryInstructions>(_onUpdateDeliveryInstructions);
    on<SelectPaymentMethod>(_onSelectPaymentMethod);
    on<ApplyPromoCode>(_onApplyPromoCode);
    on<UpdateContactInfo>(_onUpdateContactInfo);
    on<ValidateCheckout>(_onValidateCheckout);
    on<PlaceOrder>(_onPlaceOrder);
  }

  void _onLoadCheckout(LoadCheckout event, Emitter<CheckoutState> emit) async {
    emit(state.copyWith(isLoading: true));

    // Simulate loading initial data
    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(
      isLoading: false,
      deliveryAddress: '123 Main Street, City, State 12345',
      paymentMethod: 'Credit Card',
      customerName: 'John Doe',
      customerPhone: '+1 (555) 123-4567',
      customerEmail: 'john.doe@example.com',
    ));
  }

  void _onUpdateDeliveryAddress(UpdateDeliveryAddress event, Emitter<CheckoutState> emit) {
    final updatedState = state.copyWith(deliveryAddress: event.address);
    emit(updatedState);
    add(const ValidateCheckout());
  }

  void _onUpdateDeliveryInstructions(UpdateDeliveryInstructions event, Emitter<CheckoutState> emit) {
    emit(state.copyWith(deliveryInstructions: event.instructions));
  }

  void _onSelectPaymentMethod(SelectPaymentMethod event, Emitter<CheckoutState> emit) {
    final updatedState = state.copyWith(paymentMethod: event.paymentMethod);
    emit(updatedState);
    add(const ValidateCheckout());
  }

  void _onApplyPromoCode(ApplyPromoCode event, Emitter<CheckoutState> emit) {
    double discount = 0.0;

    // Simple promo code validation
    if (event.promoCode.toUpperCase() == 'WELCOME10') {
      discount = 10.0; // $10 discount
    } else if (event.promoCode.toUpperCase() == 'SAVE5') {
      discount = 5.0; // $5 discount
    }

    emit(state.copyWith(
      promoCode: event.promoCode,
      discountAmount: discount,
    ));
  }

  void _onUpdateContactInfo(UpdateContactInfo event, Emitter<CheckoutState> emit) {
    final updatedState = state.copyWith(
      customerName: event.name,
      customerPhone: event.phone,
      customerEmail: event.email,
    );
    emit(updatedState);
    add(const ValidateCheckout());
  }

  void _onValidateCheckout(ValidateCheckout event, Emitter<CheckoutState> emit) {
    final errors = <String, String>{};

    // Validate delivery address
    if (state.deliveryAddress.isEmpty) {
      errors['address'] = 'Delivery address is required';
    } else if (state.deliveryAddress.length < 10) {
      errors['address'] = 'Please enter a complete address';
    }

    // Validate payment method
    if (state.paymentMethod.isEmpty) {
      errors['payment'] = 'Please select a payment method';
    }

    // Validate contact information
    if (state.customerName.isEmpty) {
      errors['name'] = 'Name is required';
    }

    if (state.customerPhone.isEmpty) {
      errors['phone'] = 'Phone number is required';
    } else if (!_isValidPhone(state.customerPhone)) {
      errors['phone'] = 'Please enter a valid phone number';
    }

    if (state.customerEmail.isEmpty) {
      errors['email'] = 'Email is required';
    } else if (!_isValidEmail(state.customerEmail)) {
      errors['email'] = 'Please enter a valid email address';
    }

    final isValid = errors.isEmpty &&
        state.deliveryAddress.isNotEmpty &&
        state.paymentMethod.isNotEmpty;

    emit(state.copyWith(
      validationErrors: errors,
      isValid: isValid,
    ));
  }

  void _onPlaceOrder(PlaceOrder event, Emitter<CheckoutState> emit) async {
    // First validate the checkout
    add(const ValidateCheckout());

    if (!state.isValid) {
      emit(state.copyWith(error: 'Please fix all validation errors before placing order'));
      return;
    }

    emit(state.copyWith(isLoading: true, error: ''));

    try {
      // Simulate API call to place order
      await Future.delayed(const Duration(seconds: 2));

      // Generate a mock order ID
      final orderId = 'ORD${DateTime.now().millisecondsSinceEpoch}';

      emit(state.copyWith(
        isLoading: false,
        orderId: orderId,
        orderPlaced: true,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: 'Failed to place order. Please try again.',
      ));
    }
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    return RegExp(r'^[\+]?[1-9][\d]{0,15}$').hasMatch(phone.replaceAll(RegExp(r'[\s\-\(\)]'), ''));
  }
}