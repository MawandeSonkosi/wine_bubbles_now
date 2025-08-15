import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/core/routes.dart';

/// --- Brand palette ----------------------------------------------------------
const Color _kBg      = Color(0xFF0F0F0F);  // near‑black
const Color _kPrimary = Color(0xFF7A0026);  // deep maroon
const Color _kAccent  = Color(0xFFD8C09D);  // light‑gold

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: _kBg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ---- Big logo fills ~55 % of the screen height ---------------
            SizedBox(
              height: size.height * 0.55,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Image.asset(
                    'assets/categories/WINE-&-BUBBLES-LOGO.png',
                    width: size.width * 0.95,  // 95 % of screen width
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            // ---- Welcome text -------------------------------------------
            const Text(
              'Welcome Back!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: _kAccent,
              ),
            ),
            const SizedBox(height: 32),

            // ---- Form fields & actions ----------------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  // Username
                  TextField(
                    decoration: _input('Username'),
                    style: const TextStyle(color: _kAccent),
                  ),
                  const SizedBox(height: 16),

                  // Password
                  TextField(
                    obscureText: true,
                    decoration: _input('Password?'),
                    style: const TextStyle(color: _kAccent),
                  ),
                  const SizedBox(height: 8),

                  // Forgot‑password link
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.forgotPassword),
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(color: _kAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Log‑in button
                  // --- Log‑in button --------------------------------------------------
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      // ⬇️  TEMP: go directly to Home until auth is wired up
                      onPressed: () => Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.home,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _kPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'LOG IN',
                        style: TextStyle(
                          color: _kAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),


                  // Sign‑up link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(color: _kAccent),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.register,
                        ),
                        child: const Text(
                          'SIGN UP',
                          style: TextStyle(
                            color: _kAccent,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shared input decoration (same as Register & Forgot‑Password)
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
