import 'package:flutter/material.dart';

class RangeFilterSlider extends StatelessWidget {
  const RangeFilterSlider({
    super.key,
    required this.label,
    required this.values,
    required this.min,
    required this.max,
    required this.divisions,
    required this.unit,
    required this.onChanged,
  });

  final String label;
  final RangeValues values;
  final double min;
  final double max;
  final int divisions;
  final String unit;
  final ValueChanged<RangeValues> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            Text(
              '${values.start.toInt()} - ${values.end.toInt()} $unit',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        RangeSlider(
          values: values,
          min: min,
          max: max,
          divisions: divisions,
          activeColor: Theme.of(context).colorScheme.primary,
          inactiveColor:
              Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
