import 'package:flutter/material.dart';
import 'package:brastlewark/core/extensions/build_context_extensions.dart';
import 'package:brastlewark/features/home/presentation/screens/filter_gnomes_screen.dart';

class ProfessionFilter extends StatelessWidget {
  const ProfessionFilter({
    super.key,
    required this.availableProfessions,
    required this.selectedProfessions,
    required this.onSelected,
  });

  final List<String> availableProfessions;
  final Set<String> selectedProfessions;
  final void Function(String profession, bool selected) onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SectionTitle(title: context.l10n.professions.toUpperCase()),
            Text(
              'Select multiple',
              style: TextStyle(
                color: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.color
                    ?.withValues(alpha: 0.6),
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 12,
          children: availableProfessions.map((prof) {
            final isSelected = selectedProfessions.contains(prof);
            return Material(
              color: Colors.transparent,
              child: FilterChip(
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      prof,
                      style: TextStyle(
                        color: isSelected
                            ? Theme.of(context).colorScheme.onPrimary
                            : Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.color
                                ?.withValues(alpha: 0.7),
                        fontSize: 13,
                      ),
                    ),
                    if (isSelected) ...[
                      const SizedBox(width: 6),
                      Icon(
                        Icons.close,
                        size: 16,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ],
                  ],
                ),
                selected: isSelected,
                selectedColor: Theme.of(context).colorScheme.primary,
                backgroundColor: Theme.of(context).colorScheme.outline,
                checkmarkColor: Theme.of(context).colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.outline,
                    width: 1,
                  ),
                ),
                onSelected: (selected) => onSelected(prof, selected),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
