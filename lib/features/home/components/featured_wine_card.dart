import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/data/models/wine.dart';
import 'package:wine_bubbles_now/utils/app_utils.dart';

class FeaturedWineCard extends StatelessWidget {
  final Wine wine;
  final VoidCallback onTap;
  final bool showPrice;
  final bool showFarmName;

  const FeaturedWineCard({
    super.key,
    required this.wine,
    required this.onTap,
    this.showPrice = true,
    this.showFarmName = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Wine Image
            AspectRatio(
              aspectRatio: 1,
              child: Image.network(
                wine.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.grey[200],
                  child: const Center(child: Icon(Icons.wine_bar)),
                ),
              ),
            ),

            // Wine Details
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Wine Name
                  Text(
                    wine.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  // Wine Type
                  Text(
                    wine.type,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  // Farm Name (if enabled)

                  // Price (if enabled)
                  if (showPrice) ...[
                    const SizedBox(height: 8),
                    Text(
                      AppUtils.formatCurrency(wine.price),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}