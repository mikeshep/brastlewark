import 'package:flutter/material.dart';
import 'package:brastlewark/core/extensions/build_context_extensions.dart';
import 'package:brastlewark/features/home/presentation/screens/filter_gnomes_screen.dart';

class HairColorFilter extends StatelessWidget {
  const HairColorFilter({
    super.key,
    required this.availableColors,
    required this.selectedColors,
    required this.hairColorMap,
    required this.onToggle,
    required this.onClear,
  });

  final List<String> availableColors;
  final Set<String> selectedColors;
  final Map<String, Color> hairColorMap;
  final ValueChanged<String> onToggle;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SectionTitle(title: context.l10n.hairColor.toUpperCase()),
            if (selectedColors.isNotEmpty)
              GestureDetector(
                onTap: onClear,
                child: Text(
                  context.l10n.clearFilters,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: availableColors.map((colorName) {
            final color = hairColorMap[colorName] ?? Colors.grey;
            final isSelected = selectedColors.contains(colorName);
            return GestureDetector(
              onTap: () => onToggle(colorName),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(16),
                      border: isSelected
                          ? Border.all(
                              color: Theme.of(context).colorScheme.primary,
                              width: 3,
                            )
                          : null,
                    ),
                    child: isSelected
                        ? Center(
                            child: Icon(
                              Icons.check,
                              color: Theme.of(context).colorScheme.onSurface,
                              size: 32,
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    colorName,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
