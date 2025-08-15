import 'package:flutter/material.dart';

const _kPrimary = Color(0xFF7A1435);

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Us'),
        backgroundColor: _kPrimary,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(
            'Contact information and form goes here...',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
