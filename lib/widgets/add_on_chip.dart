// lib/widgets/add_on_chip.dart
import 'package:flutter/material.dart';
import 'package:wine_bubbles_now/data/models/add_on.dart';
import 'package:wine_bubbles_now/utils/app_utils.dart';

class AddOnChip extends StatelessWidget {
  final AddOn addOn;
  final bool isSelected;
  final ValueChanged<bool>? onSelected;

  const AddOnChip({
    super.key,
    required this.addOn,
    this.isSelected = false,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FilterChip(
      label: Text('${addOn.name} (${AppUtils.formatCurrency(addOn.price)})'),
      selected: isSelected,
      onSelected: onSelected,
      selectedColor: theme.primaryColor.withOpacity(0.2),
      checkmarkColor: theme.primaryColor,
      labelStyle: TextStyle(
        color: isSelected ? theme.primaryColor : theme.textTheme.bodyMedium?.color,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: isSelected ? theme.primaryColor : theme.dividerColor,
        ),
      ),
    );
  }
}