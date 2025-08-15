import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/core/routes.dart';

const _kAccent = Color(0xFFD8C09D);
const _kPrimary = Color(0xFF7A1435);

class CategoryChip extends StatelessWidget {
  final String label;
  final String image;

  const CategoryChip({
    super.key,
    required this.label,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.categoryWines,
        arguments: {'categoryName': label},
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              image,
              width: 100,
              height: 72,
              fit: BoxFit.contain, // shows full image without cropping
              errorBuilder: (context, error, stackTrace) => Center(
                child: Icon(Icons.wine_bar, size: 28, color: _kPrimary.withOpacity(0.3)),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _kAccent,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
