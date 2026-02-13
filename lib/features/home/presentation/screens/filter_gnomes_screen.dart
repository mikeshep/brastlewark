import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:brastlewark/features/home/presentation/providers/gnomes_provider.dart';
import 'package:brastlewark/core/extensions/build_context_extensions.dart';

class FilterGnomosScreen extends ConsumerStatefulWidget {
  const FilterGnomosScreen({super.key});

  @override
  ConsumerState<FilterGnomosScreen> createState() => _FilterGnomosScreenState();
}

class _FilterGnomosScreenState extends ConsumerState<FilterGnomosScreen> {
  late Set<String> selectedHairColors;
  late Set<String> selectedProfessions;
  late RangeValues ageRange;
  late RangeValues heightRange;  
  late RangeValues weightRange;
  final Map<String, Color> hairColors = {
    'Pink': Colors.pinkAccent,
    'Green': Colors.green,
    'Red': Colors.red,
    'Black': Colors.black,
    'White': Colors.grey.shade300,
    'Brown': Colors.brown,
    'Blonde': Colors.yellow.shade600,
  };

  final List<String> professions = [
    'Blacksmith',
    'Baker',
    'Gemcutter',
    'Miner',
    'Brewer',
    'Tailor',
    'Potter',
    'Cook',
    'Tax inspector',
    'Carpenter',
    'Woodcarver',
    'Stonecarver',
    'Mechanic',
    'Sculptor',
    'Farmer',
    'Medic',
    'Prospector',
    'Smelter',
    'Leatherworker',
  ];

  @override
  void initState() {
    super.initState();
    final currentFilters = ref.read(gnomesProvider).filters;
    final filterOptions = ref.read(filterOptionsProvider);
    
    selectedHairColors = Set<String>.from(currentFilters.hairColors);
    selectedProfessions = Set<String>.from(currentFilters.professions);
    ageRange = RangeValues(
      currentFilters.ageMin.clamp(filterOptions.ageMin, filterOptions.ageMax),
      currentFilters.ageMax.clamp(filterOptions.ageMin, filterOptions.ageMax),
    );
    heightRange = RangeValues(
      currentFilters.heightMin.clamp(filterOptions.heightMin, filterOptions.heightMax),
      currentFilters.heightMax.clamp(filterOptions.heightMin, filterOptions.heightMax),
    );
    weightRange = RangeValues(
      currentFilters.weightMin.clamp(filterOptions.weightMin, filterOptions.weightMax),
      currentFilters.weightMax.clamp(filterOptions.weightMin, filterOptions.weightMax),
    );
  }

  int get filteredCount => ref.watch(gnomesProvider).filteredGnomos.length;

  @override
  Widget build(BuildContext context) {
    final filterOptions = ref.watch(filterOptionsProvider);
    
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          // AppBar with Brastlewark subdomain
          Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'BRASTLEWARK',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                        letterSpacing: 2,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: Theme.of(context).colorScheme.onSurface),
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      iconSize: 28,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  context.l10n.filterGnomes,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: Theme.of(context).colorScheme.outline),
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HAIR COLOR
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SectionTitle(title: context.l10n.hairColor.toUpperCase()),
                      if (selectedHairColors.isNotEmpty)
                        GestureDetector(
                          onTap: () => setState(() => selectedHairColors.clear()),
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
                    children: filterOptions.availableHairColors.map((colorName) {
                      final color = hairColors[colorName] ?? Colors.grey;
                      final isSelected = selectedHairColors.contains(colorName);

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              selectedHairColors.remove(colorName);
                            } else {
                              selectedHairColors.add(colorName);
                            }
                          });
                        },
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

                  const SizedBox(height: 40),

                  // PROFESSIONS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SectionTitle(title: context.l10n.professions.toUpperCase()),
                      Text(
                        'Select multiple',
                        style: TextStyle(
                          color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 12,
                    children: filterOptions.availableProfessions.map((prof) {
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
                                      : Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context).colorScheme.outline,
                              width: 1,
                            ),
                          ),
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                selectedProfessions.add(prof);
                              } else {
                                selectedProfessions.remove(prof);
                              }
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 40),

                  // AGE RANGE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.l10n.age,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        '${ageRange.start.toInt()} - ${ageRange.end.toInt()} yrs',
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
                    values: ageRange,
                    min: filterOptions.ageMin,
                    max: filterOptions.ageMax,
                    divisions: 50,
                    activeColor: Theme.of(context).colorScheme.primary,
                    inactiveColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                    onChanged: (values) {
                      setState(() => ageRange = values);
                    },
                  ),

                  const SizedBox(height: 32),

                  // HEIGHT RANGE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.l10n.height,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        '${heightRange.start.toInt()} - ${heightRange.end.toInt()} cm',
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
                    values: heightRange,
                    min: filterOptions.heightMin,
                    max: filterOptions.heightMax,
                    divisions: 30,
                    activeColor: Theme.of(context).colorScheme.primary,
                    inactiveColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                    onChanged: (values) {
                      setState(() => heightRange = values);
                    },
                  ),

                  const SizedBox(height: 32),

                  // WEIGHT RANGE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.l10n.weight,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        '${weightRange.start.toInt()} - ${weightRange.end.toInt()} kg',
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
                    values: weightRange,
                    min: filterOptions.weightMin,
                    max: filterOptions.weightMax,
                    divisions: 30,
                    activeColor: Theme.of(context).colorScheme.primary,
                    inactiveColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                    onChanged: (values) {
                      setState(() => weightRange = values);
                    },
                  ),

                  const SizedBox(height: 56),
                ],
              ),
            ),
          ),
          // Divider before buttons
          Divider(height: 1, color: Theme.of(context).colorScheme.outline),
          // Action Buttons - Always visible at bottom
          Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _resetAllFilters,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Theme.of(context).colorScheme.outline),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(
                      context.l10n.reset,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _applyFilters,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text('${context.l10n.apply} ($filteredCount)'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _resetAllFilters() {
    final filterOptions = ref.read(filterOptionsProvider);
    setState(() {
      selectedHairColors.clear();
      selectedProfessions.clear();
      ageRange = RangeValues(filterOptions.ageMin, filterOptions.ageMax);
      heightRange = RangeValues(filterOptions.heightMin, filterOptions.heightMax);
      weightRange = RangeValues(filterOptions.weightMin, filterOptions.weightMax);
    });
  }

  void _applyFilters() {
    final newFilters = GnomeFilters(
      hairColors: selectedHairColors,
      professions: selectedProfessions,
      ageMin: ageRange.start,
      ageMax: ageRange.end,
      heightMin: heightRange.start,
      heightMax: heightRange.end,
      weightMin: weightRange.start,
      weightMax: weightRange.end,
    );

    ref.read(gnomesProvider.notifier).applyFilters(newFilters);
    Navigator.pop(context);
  }
}

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }
}
