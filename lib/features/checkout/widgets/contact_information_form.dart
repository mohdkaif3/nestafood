import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/checkout_bloc.dart';
import '../bloc/checkout_event.dart';
import '../bloc/checkout_state.dart';

class ContactInformationForm extends StatelessWidget {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  ContactInformationForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckoutBloc, CheckoutState>(
      builder: (context, state) {
        _nameController.text = state.customerName;
        _phoneController.text = state.customerPhone;
        _emailController.text = state.customerEmail;

        return Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Contact Information',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    border: const OutlineInputBorder(),
                    errorText: state.validationErrors['name'],
                  ),
                  onChanged: (value) {
                    _updateContactInfo(context);
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _phoneController,
                  decoration: InputDecoration(
                    labelText: 'Phone Number',
                    border: const OutlineInputBorder(),
                    errorText: state.validationErrors['phone'],
                  ),
                  keyboardType: TextInputType.phone,
                  onChanged: (value) {
                    _updateContactInfo(context);
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    border: const OutlineInputBorder(),
                    errorText: state.validationErrors['email'],
                  ),
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (value) {
                    _updateContactInfo(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _updateContactInfo(BuildContext context) {
    context.read<CheckoutBloc>().add(
      UpdateContactInfo(
        name: _nameController.text,
        phone: _phoneController.text,
        email: _emailController.text,
      ),
    );
  }
}