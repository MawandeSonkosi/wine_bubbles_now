import 'package:flutter/material.dart';

const _kAccent = Color(0xFFD8C09D);
const _kPrimary = Color(0xFF7A0026);

class QuickAccessButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const QuickAccessButton({
    Key? key,
    required this.icon,
    required this.label,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: _kPrimary.withOpacity(0.3)),
              ),
              child: Center(
                child: Icon(icon, size: 24, color: _kPrimary),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(color: _kAccent, fontSize: 12, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
