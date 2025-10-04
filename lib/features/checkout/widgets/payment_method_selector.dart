import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/checkout_bloc.dart';
import '../bloc/checkout_event.dart';
import '../bloc/checkout_state.dart';

class PaymentMethodSelector extends StatelessWidget {
  const PaymentMethodSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        return Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Payment Method',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (state.validationErrors.containsKey('payment')) ...[
                  const SizedBox(height: 8),
                  Text(
                    state.validationErrors['payment']!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 14,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                _buildPaymentMethodTile(
                  context,
                  'Credit Card',
                  Icons.credit_card,
                  state.paymentMethod == 'Credit Card',
                ),
                _buildPaymentMethodTile(
                  context,
                  'Debit Card',
                  Icons.credit_card,
                  state.paymentMethod == 'Debit Card',
                ),
                _buildPaymentMethodTile(
                  context,
                  'Cash on Delivery',
                  Icons.money,
                  state.paymentMethod == 'Cash on Delivery',
                ),
                _buildPaymentMethodTile(
                  context,
                  'Digital Wallet',
                  Icons.wallet,
                  state.paymentMethod == 'Digital Wallet',
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPaymentMethodTile(
      BuildContext context,
      String method,
      IconData icon,
      bool isSelected,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: isSelected ? Colors.blue[50] : Colors.white,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: isSelected ? Colors.blue : Colors.grey[300]!,
          width: isSelected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(icon, color: isSelected ? Colors.blue : Colors.grey),
        title: Text(
          method,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.blue : Colors.black,
          ),
        ),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: Colors.blue)
            : null,
        onTap: () {
          context.read<CheckoutBloc>().add(SelectPaymentMethod(method));
        },
      ),
    );
  }
}