import 'package:flutter/material.dart';

class FilterButton extends StatelessWidget {
  final bool hasActiveFilters;
  final VoidCallback onTap;

  const FilterButton({
    super.key,
    required this.hasActiveFilters,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final outlineColor = Theme.of(context).colorScheme.outline;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(
            color: hasActiveFilters ? primaryColor : outlineColor,
          ),
          borderRadius: BorderRadius.circular(20),
          color: hasActiveFilters
              ? primaryColor.withValues(alpha: 0.1)
              : Colors.transparent,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.filter_list,
              size: 18,
              color: hasActiveFilters ? primaryColor : textColor,
            ),
            const SizedBox(width: 6),
            Text(
              'Filtros',
              style: TextStyle(
                color: hasActiveFilters ? primaryColor : textColor,
              ),
            ),
            if (hasActiveFilters) ...[
              const SizedBox(width: 6),
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
