import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:brastlewark/features/home/presentation/providers/gnomes_provider.dart';
import 'package:brastlewark/core/extensions/build_context_extensions.dart';
import 'package:brastlewark/features/home/presentation/widgets/filter/filter_header.dart';
import 'package:brastlewark/features/home/presentation/widgets/filter/hair_color_filter.dart';
import 'package:brastlewark/features/home/presentation/widgets/filter/profession_filter.dart';
import 'package:brastlewark/features/home/presentation/widgets/filter/range_filter_slider.dart';
import 'package:brastlewark/features/home/presentation/widgets/filter/filter_action_buttons.dart';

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
          const FilterHeader(),
          Divider(height: 1, color: Theme.of(context).colorScheme.outline),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HairColorFilter(
                    availableColors: filterOptions.availableHairColors,
                    selectedColors: selectedHairColors,
                    hairColorMap: hairColors,
                    onToggle: (colorName) {
                      setState(() {
                        if (selectedHairColors.contains(colorName)) {
                          selectedHairColors.remove(colorName);
                        } else {
                          selectedHairColors.add(colorName);
                        }
                      });
                    },
                    onClear: () => setState(() => selectedHairColors.clear()),
                  ),
                  const SizedBox(height: 40),
                  ProfessionFilter(
                    availableProfessions: filterOptions.availableProfessions,
                    selectedProfessions: selectedProfessions,
                    onSelected: (prof, selected) {
                      setState(() {
                        if (selected) {
                          selectedProfessions.add(prof);
                        } else {
                          selectedProfessions.remove(prof);
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 40),
                  RangeFilterSlider(
                    label: context.l10n.age,
                    values: ageRange,
                    min: filterOptions.ageMin,
                    max: filterOptions.ageMax,
                    divisions: 50,
                    unit: 'yrs',
                    onChanged: (values) => setState(() => ageRange = values),
                  ),
                  const SizedBox(height: 32),
                  RangeFilterSlider(
                    label: context.l10n.height,
                    values: heightRange,
                    min: filterOptions.heightMin,
                    max: filterOptions.heightMax,
                    divisions: 30,
                    unit: 'cm',
                    onChanged: (values) => setState(() => heightRange = values),
                  ),
                  const SizedBox(height: 32),
                  RangeFilterSlider(
                    label: context.l10n.weight,
                    values: weightRange,
                    min: filterOptions.weightMin,
                    max: filterOptions.weightMax,
                    divisions: 30,
                    unit: 'kg',
                    onChanged: (values) => setState(() => weightRange = values),
                  ),
                  const SizedBox(height: 56),
                ],
              ),
            ),
          ),
          Divider(height: 1, color: Theme.of(context).colorScheme.outline),
          FilterActionButtons(
            filteredCount: filteredCount,
            onReset: _resetAllFilters,
            onApply: _applyFilters,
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
