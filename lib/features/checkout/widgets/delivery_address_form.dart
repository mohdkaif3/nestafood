import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/checkout_bloc.dart';
import '../bloc/checkout_event.dart';
import '../bloc/checkout_state.dart';

class DeliveryAddressForm extends StatelessWidget {
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _instructionsController = TextEditingController();

  DeliveryAddressForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        _addressController.text = state.deliveryAddress;
        _instructionsController.text = state.deliveryInstructions;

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
                      Icons.location_on_outlined,
                      color: Theme.of(context).primaryColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Delivery Address',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildAddressField(context, state),
              const SizedBox(height: 16),
              _buildInstructionsField(context),
              const SizedBox(height: 16),
              _buildAddressSuggestions(context),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAddressField(BuildContext context, CheckoutState state) {
    return TextFormField(
      controller: _addressController,
      maxLines: 2,
      style: const TextStyle(fontSize: 16),
      decoration: InputDecoration(
        labelText: 'Delivery Address',
        labelStyle: const TextStyle(color: Colors.grey),
        prefixIcon: const Icon(Icons.home, color: Colors.grey),
        suffixIcon: IconButton(
          icon: Icon(Icons.location_searching, color: Theme.of(context).primaryColor),
          onPressed: () => _showAddressSuggestions(context),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
        ),
        errorText: state.validationErrors['address'],
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      ),
      onChanged: (value) {
        context.read<CheckoutBloc>().add(UpdateDeliveryAddress(value));
      },
    );
  }

  Widget _buildInstructionsField(BuildContext context) {
    return TextFormField(
      controller: _instructionsController,
      maxLines: 2,
      style: const TextStyle(fontSize: 16),
      decoration: InputDecoration(
        labelText: 'Delivery Instructions (Optional)',
        labelStyle: const TextStyle(color: Colors.grey),
        prefixIcon: const Icon(Icons.note_add, color: Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
        ),
        hintText: 'e.g., Leave at door, Ring bell, etc.',
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      ),
      onChanged: (value) {
        context.read<CheckoutBloc>().add(UpdateDeliveryInstructions(value));
      },
    );
  }

  Widget _buildAddressSuggestions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Addresses:',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildAddressChip(context, '🏠 Home', '123 Main St, City, State 12345'),
            _buildAddressChip(context, '💼 Work', '456 Park Ave, City, State 12345'),
            _buildAddressChip(context, '📍 Other', '789 Broadway, City, State 12345'),
          ],
        ),
      ],
    );
  }

  Widget _buildAddressChip(BuildContext context, String label, String address) {
    return GestureDetector(
      onTap: () {
        _addressController.text = address;
        context.read<CheckoutBloc>().add(UpdateDeliveryAddress(address));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddressSuggestions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Select Delivery Address',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            _buildAddressOption(
              context,
              Icons.home_filled,
              'Home Address',
              '123 Main St, City, State 12345',
              Colors.blue,
            ),
            _buildAddressOption(
              context,
              Icons.work,
              'Work Address',
              '456 Park Ave, City, State 12345',
              Colors.green,
            ),
            _buildAddressOption(
              context,
              Icons.location_city,
              'Other Address',
              '789 Broadway, City, State 12345',
              Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressOption(
      BuildContext context,
      IconData icon,
      String title,
      String address,
      Color color,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          address,
          style: const TextStyle(fontSize: 14),
        ),
        trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
        onTap: () {
          _addressController.text = address;
          context.read<CheckoutBloc>().add(UpdateDeliveryAddress(address));
          Navigator.pop(context);
        },
      ),
    );
  }
}