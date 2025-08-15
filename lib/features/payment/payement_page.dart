import 'package:flutter/material.dart';

const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFE6C79C);
const _kBg = Color(0xFF121212);
const _kCardBg = Color(0xFF2A2A2A);

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  String _selectedMethod = '';

  void _confirmPayment() {
    if (_selectedMethod.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a payment method')),
      );
      return;
    }

    Navigator.pop(context, _selectedMethod); // Return selected method to Checkout
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        title: const Text(
          'Select Payment Method',
          style: TextStyle(color: _kAccent),
        ),
        backgroundColor: _kPrimary,
        iconTheme: const IconThemeData(color: _kAccent),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildPaymentOption('Online Payment'),
            _buildPaymentOption('Cash on Delivery'),
            _buildPaymentOption('Card Machine on Delivery'),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _kPrimary,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: _confirmPayment,
              child: const Text(
                'Confirm Payment Method',
                style: TextStyle(color: _kAccent, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String method) {
    return Card(
      color: _kCardBg,
      child: RadioListTile<String>(
        activeColor: _kAccent,
        title: Text(method, style: const TextStyle(color: _kAccent)),
        value: method,
        groupValue: _selectedMethod,
        onChanged: (value) {
          setState(() {
            _selectedMethod = value!;
          });
        },
      ),
    );
  }
}
