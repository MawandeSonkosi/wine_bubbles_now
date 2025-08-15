// lib/widgets/rating_bar.dart
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class AppRatingBar extends StatelessWidget {
  final double rating;
  final double itemSize;
  final bool ignoreGestures;
  final ValueChanged<double>? onRatingUpdate;

  const AppRatingBar({
    super.key,
    required this.rating,
    this.itemSize = 24,
    this.ignoreGestures = true,
    this.onRatingUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      initialRating: rating,
      minRating: 1,
      direction: Axis.horizontal,
      allowHalfRating: true,
      itemCount: 5,
      itemSize: itemSize,
      ignoreGestures: ignoreGestures,
      itemPadding: const EdgeInsets.symmetric(horizontal: 2),
      itemBuilder: (context, _) => const Icon(
        Icons.star,
        color: Colors.amber,
      ),
      onRatingUpdate: onRatingUpdate ?? (rating) {},
    );
  }
}