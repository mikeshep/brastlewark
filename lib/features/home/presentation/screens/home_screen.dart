import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/presentation/providers/gnomes_provider.dart';
import 'package:brastlewark/features/home/presentation/controllers/gnome_controller.dart';
import 'package:brastlewark/features/home/presentation/widgets/error_view.dart';
import 'package:brastlewark/features/home/presentation/widgets/loading_view.dart';
import 'package:brastlewark/features/home/presentation/widgets/empty_view.dart';
import 'package:brastlewark/features/home/presentation/widgets/success_view.dart';
import 'package:brastlewark/features/home/presentation/widgets/gnomes_header.dart';
import 'package:brastlewark/features/home/presentation/widgets/gnomes_search_bar.dart';
import 'package:brastlewark/features/home/presentation/widgets/filter_modal_dialog.dart';

class GnomesScreen extends ConsumerStatefulWidget {
  const GnomesScreen({super.key});

  @override
  ConsumerState<GnomesScreen> createState() => _GnomesScreenState();
}

class _GnomesScreenState extends ConsumerState<GnomesScreen> {
  late TextEditingController _searchController;
  late ScrollController _scrollController;
  bool _isSearchVisible = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController = ScrollController();
    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _handleScroll() {
    if (_scrollController.position.pixels > 50) {
      if (_isSearchVisible) {
        setState(() => _isSearchVisible = false);
      }
    } else if (_scrollController.position.pixels < 30) {
      if (!_isSearchVisible) {
        setState(() => _isSearchVisible = true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final gnomesAsync = ref.watch(gnomesControllerProvider);
    final filterState = ref.watch(gnomesProvider);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => ref.read(gnomesControllerProvider.notifier).refresh(),
        color: Theme.of(context).colorScheme.primary,
        child: SafeArea(
          child: Column(
            children: [
              const GnomesHeader(),
              GnomesSearchBar(
                controller: _searchController,
                isVisible: _isSearchVisible,
                onChanged: (query) =>
                    ref.read(gnomesProvider.notifier).searchGnomos(query),
              ),
              Expanded(
                child: _buildContent(gnomesAsync, filterState),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(
      AsyncValue<List<GnomeEntity>> gnomesAsync, GnomesState filterState) {
    return gnomesAsync.when(
      loading: () => const LoadingView(),
      error: (error, stackTrace) => ErrorView(
        error: error.toString(),
        onRetry: () => ref.read(gnomesControllerProvider.notifier).retry(),
      ),
      data: (gnomos) {
        Future.microtask(() {
          ref.read(gnomesProvider.notifier).setGnomosFromController(gnomos);
        });

        if (filterState.filteredGnomos.isEmpty && gnomos.isNotEmpty) {
          return SuccessView(
            gnomos: gnomos,
            scrollController: _scrollController,
            hasActiveFilters: filterState.filters.isActive,
            onFilterTap: () => showFilterModal(context),
            onClearFilters: () =>
                ref.read(gnomesProvider.notifier).resetFilters(),
          );
        }

        if (filterState.filteredGnomos.isEmpty && gnomos.isEmpty) {
          return EmptyView(
            onFilterTap: () => showFilterModal(context),
          );
        }

        return SuccessView(
          gnomos: filterState.filteredGnomos,
          scrollController: _scrollController,
          hasActiveFilters: filterState.filters.isActive,
          onFilterTap: () => showFilterModal(context),
          onClearFilters: () =>
              ref.read(gnomesProvider.notifier).resetFilters(),
        );
      },
    );
  }
}
