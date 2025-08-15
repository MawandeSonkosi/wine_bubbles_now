import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/features/cart/checkout.dart';
import '../cart/cart_provider.dart';


const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFE6C79C);
const _kBg = Color(0xFF121212);

class DeliveryPage extends ConsumerStatefulWidget {
  const DeliveryPage({super.key});

  @override
  ConsumerState<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends ConsumerState<DeliveryPage> {
  final _formKey = GlobalKey<FormState>();
  String _streetAddress = '';
  String _suburb = '';
  String _city = '';
  String _postalCode = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        title: const Text(
          'Delivery Address',
          style: TextStyle(color: _kAccent),
        ),
        backgroundColor: _kPrimary,
        iconTheme: const IconThemeData(color: _kAccent),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Address Form Fields
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildTextField(
                          label: 'Street Address',
                          onSaved: (value) => _streetAddress = value ?? '',
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          label: 'Suburb',
                          onSaved: (value) => _suburb = value ?? '',
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          label: 'City',
                          onSaved: (value) => _city = value ?? '',
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          label: 'Postal Code',
                          keyboardType: TextInputType.number,
                          onSaved: (value) => _postalCode = value ?? '',
                        ),
                      ],
                    ),
                  ),
                ),

                // Continue Button
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _kPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          final fullAddress = "$_streetAddress, $_suburb, $_city, $_postalCode";
                          ref.read(cartProvider.notifier).setDeliveryAddress(fullAddress);

                          // Navigate to CheckoutScreen instead of using named route
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CheckoutScreen(),
                            ),
                          );
                        }
                      },
                      child: const Text(
                        'Continue to Checkout',
                        style: TextStyle(
                          color: _kAccent,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required FormFieldSetter<String> onSaved,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: TextFormField(
        style: const TextStyle(color: _kAccent),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: _kAccent),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: _kAccent.withOpacity(0.5)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: _kAccent.withOpacity(0.5)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: _kAccent),
          ),
          filled: true,
          fillColor: const Color(0xFF2A2A2A),
        ),
        keyboardType: keyboardType,
        validator: (value) => value == null || value.isEmpty ? '$label is required' : null,
        onSaved: onSaved,
      ),
    );
  }
}