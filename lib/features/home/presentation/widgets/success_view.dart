import 'package:flutter/material.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/presentation/widgets/filter_button.dart';
import 'package:brastlewark/features/home/presentation/widgets/gnome_card.dart';

class SuccessView extends StatelessWidget {
  final List<GnomeEntity> gnomos;
  final ScrollController scrollController;
  final bool hasActiveFilters;
  final VoidCallback onFilterTap;
  final VoidCallback onClearFilters;

  const SuccessView({
    super.key,
    required this.gnomos,
    required this.scrollController,
    required this.hasActiveFilters,
    required this.onFilterTap,
    required this.onClearFilters,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '${gnomos.length} ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    TextSpan(
                      text: 'HABITANTES',
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (hasActiveFilters) ...[
                    GestureDetector(
                      onTap: onClearFilters,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.error.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(
                          Icons.close,
                          size: 18,
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  FilterButton(
                    hasActiveFilters: hasActiveFilters,
                    onTap: onFilterTap,
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            controller: scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: gnomos.length,
            itemBuilder: (context, index) {
              return GnomeCard(gnome: gnomos[index]);
            },
          ),
        ),
      ],
    );
  }
}
