import 'package:flutter/material.dart';

const _kPrimary = Color(0xFF7A1435);

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        backgroundColor: _kPrimary,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(
            'Terms and conditions content goes here...',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
