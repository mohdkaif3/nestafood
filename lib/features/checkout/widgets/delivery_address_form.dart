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

        return Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Delivery Address',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _addressController,
                  decoration: InputDecoration(
                    labelText: 'Delivery Address',
                    border: const OutlineInputBorder(),
                    errorText: state.validationErrors['address'],
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.location_on),
                      onPressed: () => _showAddressSuggestions(context),
                    ),
                  ),
                  maxLines: 2,
                  onChanged: (value) {
                    context.read<CheckoutBloc>().add(UpdateDeliveryAddress(value));
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _instructionsController,
                  decoration: const InputDecoration(
                    labelText: 'Delivery Instructions (Optional)',
                    border: OutlineInputBorder(),
                    hintText: 'e.g., Leave at door, Ring bell, etc.',
                  ),
                  maxLines: 2,
                  onChanged: (value) {
                    context.read<CheckoutBloc>().add(UpdateDeliveryInstructions(value));
                  },
                ),
                const SizedBox(height: 8),
                _buildAddressSuggestions(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAddressSuggestions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        const Text(
          'Suggested Addresses:',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            _buildAddressChip('123 Main St, City, State 12345'),
            _buildAddressChip('456 Park Ave, City, State 12345'),
            _buildAddressChip('789 Broadway, City, State 12345'),
          ],
        ),
      ],
    );
  }

  Widget _buildAddressChip(String address) {
    return GestureDetector(
      onTap: () {
        _addressController.text = address;
      },
      child: Chip(
        label: Text(
          address.length > 20 ? '${address.substring(0, 20)}...' : address,
          style: const TextStyle(fontSize: 12),
        ),
        backgroundColor: Colors.grey[100],
      ),
    );
  }

  void _showAddressSuggestions(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Delivery Address'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('Home Address'),
                subtitle: const Text('123 Main St, City, State 12345'),
                onTap: () {
                  context.read<CheckoutBloc>().add(const UpdateDeliveryAddress('123 Main St, City, State 12345'));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.work),
                title: const Text('Work Address'),
                subtitle: const Text('456 Park Ave, City, State 12345'),
                onTap: () {
                  context.read<CheckoutBloc>().add(const UpdateDeliveryAddress('456 Park Ave, City, State 12345'));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.location_city),
                title: const Text('Other Address'),
                subtitle: const Text('789 Broadway, City, State 12345'),
                onTap: () {
                  context.read<CheckoutBloc>().add(const UpdateDeliveryAddress('789 Broadway, City, State 12345'));
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}