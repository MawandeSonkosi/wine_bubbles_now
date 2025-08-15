import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/features/booking/booking_provider.dart';

class AddOnSelector extends ConsumerWidget {
  const AddOnSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(bookingProvider);
    // In a real app, you would fetch these from a service
    final availableAddOns = [
      AddOn(id: 1, name: 'Cheese Platter', price: 15.0, category: 'Cheese Platter'),
      AddOn(id: 2, name: 'Chocolate Pairing', price: 12.0, category: 'Chocolate'),
      AddOn(id: 3, name: 'Premium Glassware', price: 8.0, category: 'Biltong'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Add-ons',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: availableAddOns.map((addOn) {
            final isSelected = provider.selectedAddOns.contains(addOn);
            return FilterChip(
              label: Text('${addOn.name} (\$${addOn.price})'),
              selected: isSelected,
              onSelected: (_) =>
                  ref.read(bookingProvider.notifier).toggleAddOn(addOn),
              selectedColor:
              Theme.of(context).colorScheme.primary.withOpacity(0.2),
              checkmarkColor: Theme.of(context).colorScheme.primary,
              labelStyle: TextStyle(
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : null,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
