// Presentation State Management with Riverpod

import 'package:brastlewark/features/home/presentation/controllers/gnome_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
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
    this.ageMax = 500,
    this.heightMin = 50,
    this.heightMax = 200,
    this.weightMin = 0,
    this.weightMax = 100,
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
      ageMin != 0 ||
      ageMax != 500 ||
      heightMin != 50 ||
      heightMax != 200 ||
      weightMin != 0 ||
      weightMax != 100;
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

    // Extract unique hair colors
    final hairColors = <String>{};
    for (final gnome in gnomos) {
      hairColors.add(gnome.hairColor);
    }

    // Extract unique professions
    final professions = <String>{};
    for (final gnome in gnomos) {
      professions.addAll(gnome.professions);
    }

    // Calculate min/max values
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
// STATE NOTIFIER FOR UI STATE MANAGEMENT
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

class GnomesNotifier extends StateNotifier<GnomesState> {
  List<GnomeEntity> _allGnomos = [];

  GnomesNotifier() : super(const GnomesState());

  /// Update the full gnomos list from controller
  void setGnomosFromController(List<GnomeEntity> gnomos) {
    _allGnomos = gnomos;
    _applyAllFilters();
  }

  /// Search gnomos by name
  /// Flow: UI → Notifier → _applyAllFilters
  Future<void> searchGnomos(String query) async {
    state = state.copyWith(searchQuery: query);
    _applyAllFilters();
  }

  /// Apply filters to gnomos
  /// Flow: UI → Notifier → _applyAllFilters
  void applyFilters(GnomeFilters newFilters) {
    state = state.copyWith(filters: newFilters);
    _applyAllFilters();
  }

  /// Reset all filters and search
  /// Flow: UI → Notifier → _applyAllFilters
  void resetFilters() {
    state = state.copyWith(
      filters: const GnomeFilters(),
      searchQuery: '',
    );
    _applyAllFilters();
  }

  /// Internal method to apply all filters and search to the gnomos list
  void _applyAllFilters() {
    var results = _allGnomos;

    // Apply search query
    if (state.searchQuery.isNotEmpty) {
      final lowerQuery = state.searchQuery.toLowerCase();
      results = results.where((gnome) {
        return gnome.name.toLowerCase().contains(lowerQuery);
      }).toList();
    }

    // Apply hair color filter
    if (state.filters.hairColors.isNotEmpty) {
      results = results.where((gnome) {
        return state.filters.hairColors.contains(gnome.hairColor);
      }).toList();
    }

    // Apply professions filter
    if (state.filters.professions.isNotEmpty) {
      results = results.where((gnome) {
        return gnome.professions
            .any((p) => state.filters.professions.contains(p));
      }).toList();
    }

    // Apply age range filter
    results = results.where((gnome) {
      return gnome.age >= state.filters.ageMin &&
          gnome.age <= state.filters.ageMax;
    }).toList();

    // Apply height range filter
    results = results.where((gnome) {
      return gnome.height >= state.filters.heightMin &&
          gnome.height <= state.filters.heightMax;
    }).toList();

    // Apply weight range filter
    results = results.where((gnome) {
      return gnome.weight >= state.filters.weightMin &&
          gnome.weight <= state.filters.weightMax;
    }).toList();

    state = state.copyWith(filteredGnomos: results);
  }
}

// ─────────────────────────────────────────
// PROVIDERS
// ─────────────────────────────────────────

/// Main state provider for gnomes filtering and search
/// Flow: UI → provider state → GnomesNotifier
final gnomesProvider = StateNotifierProvider<GnomesNotifier, GnomesState>((ref) {
  return GnomesNotifier();
});

/// Provider for dynamic filter options (hair colors, professions, ranges)
/// Gets data from the gnomes controller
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
    error: (_, __) => const FilterOptions(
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
