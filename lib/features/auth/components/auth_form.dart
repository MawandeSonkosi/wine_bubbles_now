import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/utils/validation_utils.dart';
import 'package:wine_bubbles_now/widgets/app_button.dart';
import 'package:wine_bubbles_now/widgets/app_text_field.dart';

class AuthForm extends StatefulWidget {
  final bool isLogin;

  const AuthForm({super.key, required this.isLogin});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          if (!widget.isLogin) ...[
            AppTextField(
              controller: _nameController,
              labelText: 'Full Name',
              validator: (value) => ValidationUtils.validateNotEmpty(value, 'Name'),
            ),
            const SizedBox(height: 16),
          ],
          AppTextField(
            controller: _emailController,
            labelText: 'Email',
            keyboardType: TextInputType.emailAddress,
            validator: ValidationUtils.validateEmail,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _passwordController,
            labelText: 'Password',
            obscureText: true,
            validator: ValidationUtils.validatePassword,
          ),
          if (!widget.isLogin) ...[
            const SizedBox(height: 16),
            AppTextField(
              controller: _phoneController,
              labelText: 'Phone Number',
              keyboardType: TextInputType.phone,
              validator: ValidationUtils.validatePhoneNumber,
            ),
          ],
          const SizedBox(height: 24),
          AppButton(
            text: widget.isLogin ? 'Login' : 'Register',
            onPressed: _isSubmitting ? null : _handleSubmitPressed,
            isLoading: _isSubmitting,
          ),
        ],
      ),
    );
  }

  void _handleSubmitPressed() {
    // Directly navigate to HomeScreen without validation
    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}