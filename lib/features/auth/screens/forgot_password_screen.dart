import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/core/routes.dart';

const Color _kBg      = Color(0xFF0F0F0F);
const Color _kPrimary = Color(0xFF7A0026);
const Color _kAccent  = Color(0xFFD8C09D);

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  InputDecoration _input(String hint) => InputDecoration(
    filled: true,
    fillColor: _kPrimary,
    hintText: hint,
    hintStyle: const TextStyle(color: _kAccent),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        elevation: 0,
        iconTheme: const IconThemeData(color: _kAccent),
        title: const Text(
          'Forgot Password',
          style: TextStyle(
            color: _kAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Instructions
                const Text(
                  'Enter your email address and we’ll send you a link to reset your password.',
                  style: TextStyle(color: _kAccent, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Email field
                TextFormField(
                  controller: _emailCtrl,
                  decoration: _input('Email'),
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(color: _kAccent),
                  validator: (v) =>
                  (v == null || !v.contains('@')) ? 'Enter a valid email' : null,
                ),
                const SizedBox(height: 24),

                // Send reset link button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // TODO: call backend to send reset‑link email
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Reset link sent! Check your inbox.'),
                          ),
                        );
                        Navigator.pop(context); // back to login
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _kPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'SEND RESET LINK',
                      style: TextStyle(
                        color: _kAccent,
                        fontWeight: FontWeight.bold,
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
}
