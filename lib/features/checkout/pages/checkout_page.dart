import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/checkout_bloc.dart';
import '../bloc/checkout_event.dart';
import '../bloc/checkout_state.dart';
import '../widgets/delivery_address_form.dart';
import '../widgets/payment_method_selector.dart';
import '../widgets/order_summary_card.dart';
import '../widgets/place_order_button.dart';
import '../widgets/contact_information_form.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CheckoutBloc()..add(const LoadCheckout()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Checkout'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        body: BlocListener<CheckoutBloc, CheckoutState>(
          listener: (context, state) {
            if (state.orderPlaced) {
              // Navigate to order confirmation page
              _navigateToOrderConfirmation(context, state.orderId);
            }
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ContactInformationForm(),
                const SizedBox(height: 16),
                DeliveryAddressForm(),
                const SizedBox(height: 16),
                PaymentMethodSelector(),
                const SizedBox(height: 16),
                OrderSummaryCard(),
                const SizedBox(height: 16),
                PlaceOrderButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToOrderConfirmation(BuildContext context, String orderId) {
    // TODO: Implement navigation to order confirmation page
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order $orderId placed successfully!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );

    // Clear cart and navigate to confirmation
    Future.delayed(const Duration(seconds: 2), () {
      // context.read<CartBloc>().add(ClearCart());
      // Navigator.pushNamed(context, '/order-confirmation', arguments: orderId);
    });
  }
}