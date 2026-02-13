import 'package:brastlewark/features/home/presentation/controllers/gnome_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';

// ─────────────────────────────────────────
// FILTER MODEL
// ─────────────────────────────────────────

class GnomeFilters {
  final Set<String> hairColors;
  final Set<String> professions;
  final double ageMin;
  final double ageMax;
  final double heightMin;
  final double heightMax;
  final double weightMin;
  final double weightMax;

  const GnomeFilters({
    this.hairColors = const {},
    this.professions = const {},
    this.ageMin = 0,
    this.ageMax = double.infinity,
    this.heightMin = 0,
    this.heightMax = double.infinity,
    this.weightMin = 0,
    this.weightMax = double.infinity,
  });

  GnomeFilters copyWith({
    Set<String>? hairColors,
    Set<String>? professions,
    double? ageMin,
    double? ageMax,
    double? heightMin,
    double? heightMax,
    double? weightMin,
    double? weightMax,
  }) {
    return GnomeFilters(
      hairColors: hairColors ?? this.hairColors,
      professions: professions ?? this.professions,
      ageMin: ageMin ?? this.ageMin,
      ageMax: ageMax ?? this.ageMax,
      heightMin: heightMin ?? this.heightMin,
      heightMax: heightMax ?? this.heightMax,
      weightMin: weightMin ?? this.weightMin,
      weightMax: weightMax ?? this.weightMax,
    );
  }

  bool get isActive =>
      hairColors.isNotEmpty ||
      professions.isNotEmpty ||
      ageMin > 0 ||
      ageMax < double.infinity ||
      heightMin > 0 ||
      heightMax < double.infinity ||
      weightMin > 0 ||
      weightMax < double.infinity;
}

// ─────────────────────────────────────────
// FILTER OPTIONS MODEL (Dynamic values from data)
// ─────────────────────────────────────────

class FilterOptions {
  final List<String> availableHairColors;
  final List<String> availableProfessions;
  final double ageMin;
  final double ageMax;
  final double heightMin;
  final double heightMax;
  final double weightMin;
  final double weightMax;

  const FilterOptions({
    required this.availableHairColors,
    required this.availableProfessions,
    required this.ageMin,
    required this.ageMax,
    required this.heightMin,
    required this.heightMax,
    required this.weightMin,
    required this.weightMax,
  });

  factory FilterOptions.fromGnomes(List<GnomeEntity> gnomos) {
    if (gnomos.isEmpty) {
      return const FilterOptions(
        availableHairColors: [],
        availableProfessions: [],
        ageMin: 0,
        ageMax: 500,
        heightMin: 50,
        heightMax: 200,
        weightMin: 0,
        weightMax: 100,
      );
    }

    final hairColors = <String>{};
    final professions = <String>{};
    for (final gnome in gnomos) {
      hairColors.add(gnome.hairColor);
      professions.addAll(gnome.professions);
    }

    final ages = gnomos.map((g) => g.age.toDouble()).toList();
    final heights = gnomos.map((g) => g.height).toList();
    final weights = gnomos.map((g) => g.weight).toList();

    return FilterOptions(
      availableHairColors: hairColors.toList()..sort(),
      availableProfessions: professions.toList()..sort(),
      ageMin: ages.reduce((a, b) => a < b ? a : b),
      ageMax: ages.reduce((a, b) => a > b ? a : b),
      heightMin: heights.reduce((a, b) => a < b ? a : b),
      heightMax: heights.reduce((a, b) => a > b ? a : b),
      weightMin: weights.reduce((a, b) => a < b ? a : b),
      weightMax: weights.reduce((a, b) => a > b ? a : b),
    );
  }
}

// ─────────────────────────────────────────
// STATE
// ─────────────────────────────────────────

class GnomesState {
  final List<GnomeEntity> filteredGnomos;
  final String searchQuery;
  final GnomeFilters filters;

  const GnomesState({
    this.filteredGnomos = const [],
    this.searchQuery = '',
    this.filters = const GnomeFilters(),
  });

  GnomesState copyWith({
    List<GnomeEntity>? filteredGnomos,
    String? searchQuery,
    GnomeFilters? filters,
  }) {
    return GnomesState(
      filteredGnomos: filteredGnomos ?? this.filteredGnomos,
      searchQuery: searchQuery ?? this.searchQuery,
      filters: filters ?? this.filters,
    );
  }
}

// ─────────────────────────────────────────
// NOTIFIER (modern Riverpod pattern)
// ─────────────────────────────────────────

class GnomesNotifier extends Notifier<GnomesState> {
  List<GnomeEntity> _allGnomos = [];

  @override
  GnomesState build() {
    ref.listen(gnomesControllerProvider, (_, next) {
      final gnomos = next.value;
      if (gnomos != null) {
        _allGnomos = gnomos;
        state = _applyAllFilters(_allGnomos, state.searchQuery, state.filters);
      }
    });
    return const GnomesState();
  }

  void setGnomosFromController(List<GnomeEntity> gnomos) {
    _allGnomos = gnomos;
    state = _applyAllFilters(_allGnomos, state.searchQuery, state.filters);
  }

  void searchGnomos(String query) {
    state = _applyAllFilters(_allGnomos, query, state.filters);
  }

  void applyFilters(GnomeFilters newFilters) {
    state = _applyAllFilters(_allGnomos, state.searchQuery, newFilters);
  }

  void resetFilters() {
    state = _applyAllFilters(_allGnomos, '', const GnomeFilters());
  }

  GnomesState _applyAllFilters(
    List<GnomeEntity> allGnomos,
    String searchQuery,
    GnomeFilters filters,
  ) {
    var results = allGnomos;

    if (searchQuery.isNotEmpty) {
      final lowerQuery = searchQuery.toLowerCase();
      results = results
          .where((g) => g.name.toLowerCase().contains(lowerQuery))
          .toList();
    }

    if (filters.hairColors.isNotEmpty) {
      results = results
          .where((g) => filters.hairColors.contains(g.hairColor))
          .toList();
    }

    if (filters.professions.isNotEmpty) {
      results = results
          .where((g) => g.professions.any((p) => filters.professions.contains(p)))
          .toList();
    }

    results = results.where((g) {
      return g.age >= filters.ageMin &&
          g.age <= filters.ageMax &&
          g.height >= filters.heightMin &&
          g.height <= filters.heightMax &&
          g.weight >= filters.weightMin &&
          g.weight <= filters.weightMax;
    }).toList();

    return GnomesState(
      filteredGnomos: results,
      searchQuery: searchQuery,
      filters: filters,
    );
  }
}

// ─────────────────────────────────────────
// PROVIDERS
// ─────────────────────────────────────────

final gnomesProvider = NotifierProvider<GnomesNotifier, GnomesState>(
  GnomesNotifier.new,
);

final filterOptionsProvider = Provider<FilterOptions>((ref) {
  final gnomesAsync = ref.watch(gnomesControllerProvider);

  return gnomesAsync.when(
    data: (gnomos) => FilterOptions.fromGnomes(gnomos),
    loading: () => const FilterOptions(
      availableHairColors: [],
      availableProfessions: [],
      ageMin: 0,
      ageMax: 500,
      heightMin: 50,
      heightMax: 200,
      weightMin: 0,
      weightMax: 100,
    ),
    error: (_, _) => const FilterOptions(
      availableHairColors: [],
      availableProfessions: [],
      ageMin: 0,
      ageMax: 500,
      heightMin: 50,
      heightMax: 200,
      weightMin: 0,
      weightMax: 100,
    ),
  );
});
