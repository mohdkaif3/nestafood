import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nestafood/features/checkout/bloc/checkout_bloc.dart';
import 'package:nestafood/features/checkout/bloc/checkout_event.dart';
import 'package:nestafood/features/checkout/bloc/checkout_state.dart';

void main() {
  group('CheckoutBloc', () {
    late CheckoutBloc checkoutBloc;

    setUp(() {
      checkoutBloc = CheckoutBloc();
    });

    tearDown(() {
      checkoutBloc.close();
    });

    test('initial state is CheckoutState', () {
      expect(checkoutBloc.state, equals(const CheckoutState()));
    });

    blocTest<CheckoutBloc, CheckoutState>(
      'emits updated state when UpdateDeliveryAddress is added',
      build: () => checkoutBloc,
      act: (bloc) => bloc.add(const UpdateDeliveryAddress('123 Main St')),
      expect: () => [
        const CheckoutState(deliveryAddress: '123 Main St'),
      ],
    );

    blocTest<CheckoutBloc, CheckoutState>(
      'emits updated state when SelectPaymentMethod is added',
      build: () => checkoutBloc,
      act: (bloc) => bloc.add(const SelectPaymentMethod('Credit Card')),
      expect: () => [
        const CheckoutState(paymentMethod: 'Credit Card'),
      ],
    );

    blocTest<CheckoutBloc, CheckoutState>(
      'applies discount when valid promo code is applied',
      build: () => checkoutBloc,
      act: (bloc) => bloc.add(const ApplyPromoCode(promoCode: 'WELCOME10')),
      expect: () => [
        const CheckoutState(promoCode: 'WELCOME10', discountAmount: 10.0),
      ],
    );

    blocTest<CheckoutBloc, CheckoutState>(
      'validates checkout and sets isValid to true when all fields are valid',
      build: () => checkoutBloc,
      act: (bloc) {
        bloc.add(const UpdateDeliveryAddress('123 Main Street, City, State 12345'));
        bloc.add(const SelectPaymentMethod('Credit Card'));
        bloc.add(const UpdateContactInfo(
          name: 'John Doe',
          phone: '+1234567890',
          email: 'john@example.com',
        ));
      },
      expect: () => [
        const CheckoutState(deliveryAddress: '123 Main Street, City, State 12345'),
        const CheckoutState(
          deliveryAddress: '123 Main Street, City, State 12345',
          paymentMethod: 'Credit Card',
        ),
        const CheckoutState(
          deliveryAddress: '123 Main Street, City, State 12345',
          paymentMethod: 'Credit Card',
          customerName: 'John Doe',
          customerPhone: '+1234567890',
          customerEmail: 'john@example.com',
          isValid: true,
        ),
      ],
    );
  });
}