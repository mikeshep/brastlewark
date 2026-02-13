import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/presentation/providers/gnomes_provider.dart';
import 'package:brastlewark/features/home/presentation/controllers/gnome_controller.dart';
import 'package:brastlewark/features/home/presentation/screens/filter_gnomes_screen.dart';
import 'package:brastlewark/features/home/presentation/widgets/error_view.dart';
import 'package:brastlewark/features/home/presentation/widgets/loading_view.dart';
import 'package:brastlewark/features/home/presentation/widgets/empty_view.dart';
import 'package:brastlewark/features/home/presentation/widgets/success_view.dart';
import 'package:brastlewark/core/extensions/build_context_extensions.dart';

// ──────────────────────────────────────────
// MAIN SCREEN - ConsumerStatefulWidget
// ──────────────────────────────────────────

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

  Future<void> _refreshGnomos() async {
    await ref.read(gnomesControllerProvider.notifier).refresh();
  }

  void _showFilterModal() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      barrierLabel: 'Filter',
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) {
        return const FilterGnomosScreen();
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return _buildModalTransition(animation, child);
      },
    );
  }

  Widget _buildModalTransition(Animation<double> animation, Widget child) {
    return ScaleTransition(
      scale: Tween<double>(begin: 1.0, end: 0.95).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOut),
      ),
      child: Stack(
        children: [
          _buildBackgroundScale(animation),
          _buildModalContainer(animation, child),
        ],
      ),
    );
  }

  Widget _buildBackgroundScale(Animation<double> animation) {
    return ScaleTransition(
      scale: Tween<double>(begin: 1.0, end: 0.95).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOut),
      ),
      child: Container(color: Colors.transparent),
    );
  }

  Widget _buildModalContainer(Animation<double> animation, Widget child) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOut),
        ),
        child: _buildModalContent(animation, child),
      ),
    );
  }

  Widget _buildModalContent(Animation<double> animation, Widget child) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.9, end: 1.0).animate(
        CurvedAnimation(parent: animation, curve: Curves.easeOut),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: _buildModalDecoration(),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
            maxWidth: double.infinity,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: child,
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildModalDecoration() {
    return BoxDecoration(
      color: Theme.of(context).scaffoldBackgroundColor,
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.3),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final gnomesAsync = ref.watch(gnomesControllerProvider);
    final filterState = ref.watch(gnomesProvider);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _refreshGnomos,
        color: Theme.of(context).colorScheme.primary,
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildSearchBar(),
              Expanded(
                child: _buildContent(gnomesAsync, filterState),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.gnomesTitle,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: _isSearchVisible ? 70 : 0,
      child: _isSearchVisible ? _buildSearchTextField() : null,
    );
  }

  Widget _buildSearchTextField() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: TextField(
        controller: _searchController,
        autocorrect: false,
        enableSuggestions: false,
        onChanged: (query) {
          ref.read(gnomesProvider.notifier).searchGnomos(query);
        },
        decoration: InputDecoration(
          hintText: context.l10n.searchGnomes,
          prefixIcon: Icon(
            Icons.search,
            color: Theme.of(context).colorScheme.primary,
          ),
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildContent(AsyncValue<List<GnomeEntity>> gnomesAsync, GnomesState filterState) {
    return gnomesAsync.when(
      loading: () => const LoadingView(),
      error: (error, stackTrace) => ErrorView(
        error: error.toString(),
        onRetry: () => ref.read(gnomesControllerProvider.notifier).retry(),
      ),
      data: (gnomos) {
        // Update filtered gnomos whenever data changes
        Future.microtask(() {
          ref.read(gnomesProvider.notifier).setGnomosFromController(gnomos);
        });

        if (filterState.filteredGnomos.isEmpty && gnomos.isNotEmpty) {
          // First load - initialize filtered gnomos
          final currentGnomos = gnomos;
          return SuccessView(
            gnomos: currentGnomos,
            scrollController: _scrollController,
            hasActiveFilters: filterState.filters.isActive,
            onFilterTap: _showFilterModal,
            onClearFilters: () {
              ref.read(gnomesProvider.notifier).resetFilters();
            },
          );
        }

        if (filterState.filteredGnomos.isEmpty && gnomos.isEmpty) {
          return EmptyView(
            onFilterTap: _showFilterModal,
          );
        }

        return SuccessView(
          gnomos: filterState.filteredGnomos,
          scrollController: _scrollController,
          hasActiveFilters: filterState.filters.isActive,
          onFilterTap: _showFilterModal,
          onClearFilters: () {
            ref.read(gnomesProvider.notifier).resetFilters();
          },
        );
      },
    );
  }
}