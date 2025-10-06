import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/cart_item_model.dart';
import '../../../data/models/order_model.dart';
import '../../../data/models/restaurant_model.dart';
import '../../order/pages/order_confirmation_page.dart';
import '../bloc/checkout_bloc.dart';
import '../bloc/checkout_event.dart';
import '../bloc/checkout_state.dart';
import '../widgets/delivery_address_form.dart';
import '../widgets/payment_method_selector.dart';
import '../widgets/order_summary_card.dart';
import '../widgets/place_order_button.dart';
import '../widgets/contact_information_form.dart';

class CheckoutPage extends StatelessWidget {
  final Restaurant restaurant;
  const CheckoutPage({super.key, required this.restaurant});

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
              // ✅ FIX: Pass the entire 'state' object, which is CheckoutState
              _navigateToOrderConfirmation(context, state);
            }
          },
          child: SingleChildScrollView(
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


  void _navigateToOrderConfirmation(BuildContext context, CheckoutState state) {
    // You need to get the actual cart items from your CartBloc or state
    // For now, using empty list - replace with actual cart items
    final List<CartItem> cartItems = [];

    // Calculate totals (replace with your actual calculation logic)
    final double subtotal = cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
    final double deliveryFee = restaurant.deliveryFee;
    final double taxAmount = subtotal * 0.1; // 10% tax example
    final double totalAmount = subtotal + deliveryFee + taxAmount;

    final Order newOrder = Order(
      id: state.orderId,
      restaurant: restaurant,
      items: cartItems,
      totalAmount: totalAmount,
      deliveryAddress: state.deliveryAddress,
      orderTime: DateTime.now(),
      status: OrderStatus.confirmed, // Use the enum value, not string
      paymentMethod: state.paymentMethod,
      customerName: state.customerName,
      customerPhone: state.customerPhone,
      specialInstructions: state.deliveryInstructions,
      deliveryFee: deliveryFee,
      taxAmount: taxAmount,
      discountAmount: state.discountAmount,
    );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => OrderConfirmationPage(order: newOrder),
      ),
    );
  }
}