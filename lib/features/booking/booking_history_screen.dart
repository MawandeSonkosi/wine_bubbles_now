import 'package:flutter/material.dart';

const _kPrimary = Color(0xFF7A0026);
const _kAccent = Color(0xFFD8C09D);
const _kBg = Color(0xFF0F0F0F);

class BookingHistoryScreen extends StatelessWidget {
  const BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kPrimary,
        title: const Text(
          'Booking History',
          style: TextStyle(color: _kAccent, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 3,
        separatorBuilder: (_, __) => const Divider(color: Colors.white12),
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('African Wine Bar - Booking #${index + 1}', style: const TextStyle(color: _kAccent)),
            subtitle: const Text('Completed • 20 June 2025', style: TextStyle(color: Colors.white70)),
            trailing: const Icon(Icons.chevron_right, color: Colors.white54),
            onTap: () {},
          );
        },
      ),
    );
  }
}
