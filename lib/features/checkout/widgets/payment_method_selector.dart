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
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.payment_outlined,
                      color: Theme.of(context).primaryColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Payment Method',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              if (state.validationErrors.containsKey('payment')) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.error_outline, color: Colors.red, size: 16),
                      const SizedBox(width: 8),
                      Text(
                        state.validationErrors['payment']!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 20),
              _buildPaymentMethodTile(
                context,
                'Credit Card',
                Icons.credit_card,
                'Pay with credit card',
                state.paymentMethod == 'Credit Card',
              ),
              _buildPaymentMethodTile(
                context,
                'Debit Card',
                Icons.credit_card,
                'Pay with debit card',
                state.paymentMethod == 'Debit Card',
              ),
              _buildPaymentMethodTile(
                context,
                'Cash on Delivery',
                Icons.money,
                'Pay when order arrives',
                state.paymentMethod == 'Cash on Delivery',
              ),
              _buildPaymentMethodTile(
                context,
                'Digital Wallet',
                Icons.wallet,
                'Pay with digital wallet',
                state.paymentMethod == 'Digital Wallet',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPaymentMethodTile(
      BuildContext context,
      String method,
      IconData icon,
      String description,
      bool isSelected,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? Theme.of(context).primaryColor : Colors.grey[300]!,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isSelected ? Theme.of(context).primaryColor : Colors.grey[200],
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: isSelected ? Colors.white : Colors.grey[600]),
        ),
        title: Text(
          method,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isSelected ? Theme.of(context).primaryColor : Colors.black87,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          description,
          style: TextStyle(
            color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.8) : Colors.grey[600],
            fontSize: 14,
          ),
        ),
        trailing: isSelected
            ? Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 16),
        )
            : Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.circle, color: Colors.grey[100], size: 16),
        ),
        onTap: () {
          context.read<CheckoutBloc>().add(SelectPaymentMethod(method));
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}