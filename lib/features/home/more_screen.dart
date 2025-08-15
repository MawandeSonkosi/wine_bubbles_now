import 'package:flutter/material.dart';
import 'terms_conditions_screen.dart';
import 'contact_us_screen.dart';
import 'faq_screen.dart';

const _kAccent = Color(0xFFD8C09D);

class MoreScreen extends StatelessWidget {
  const MoreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        MoreItem(
          icon: Icons.assignment,
          title: 'Terms & Conditions',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TermsAndConditionsScreen()),
          ),
        ),
        MoreItem(
          icon: Icons.contact_support,
          title: 'Contact Us',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ContactUsScreen()),
          ),
        ),
        MoreItem(
          icon: Icons.help,
          title: 'FAQs',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FAQScreen()),
          ),
        ),
      ],
    );
  }
}

class MoreItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const MoreItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: _kAccent),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}
