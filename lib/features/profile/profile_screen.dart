import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/features/auth/screens/login_screen.dart';
import 'package:wine_bubbles_now/features/profile/change_password_screen.dart';
import 'package:wine_bubbles_now/features/profile/edit_profile_screen.dart';

const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFD8C09D);
const _kBg = Color(0xFF0F0F0F);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kPrimary,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: _kAccent,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            shadows: [Shadow(color: Colors.black54, blurRadius: 4)],
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.edit, color: _kAccent),
            title: const Text('Edit Profile', style: TextStyle(color: _kAccent)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditProfileScreen()),
              );
            },
          ),
          const Divider(color: Colors.grey),
          ListTile(
            leading: const Icon(Icons.lock, color: _kAccent),
            title: const Text('Change Password', style: TextStyle(color: _kAccent)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ChangePasswordScreen()),
              );
            },
          ),
          const Divider(color: Colors.grey),
          ListTile(
            leading: const Icon(Icons.logout, color: _kAccent),
            title: const Text('Logout', style: TextStyle(color: _kAccent)),
            onTap: () {
              // Clear any auth/session if needed before navigating
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
