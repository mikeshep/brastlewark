import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/presentation/controllers/gnome_controller.dart';
import 'package:brastlewark/features/gnome_detail/presentation/widgets/image_header_widget.dart';
import 'package:brastlewark/features/gnome_detail/presentation/widgets/stat_card_widget.dart';
import 'package:brastlewark/features/gnome_detail/presentation/widgets/age_badge_widget.dart';
import 'package:brastlewark/features/gnome_detail/presentation/widgets/friend_card_widget.dart';

class GnomeDetailScreen extends ConsumerStatefulWidget {
  final GnomeEntity gnome;

  const GnomeDetailScreen({
    super.key,
    required this.gnome,
  });

  @override
  ConsumerState<GnomeDetailScreen> createState() => _GnomeDetailScreenState();
}

class _GnomeDetailScreenState extends ConsumerState<GnomeDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _buildContent(),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // HEADER WITH IMAGE AND GRADIENT
          _buildImageHeader(),
          
          // CONTENT
          Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // RESIDENT BADGE + NAME + AGE
                _buildTitleSection(),
                
                const SizedBox(height: 32),

                // STATS (HEIGHT, WEIGHT, HAIR)
                _buildStatsSection(),

                // PROFESSIONS (only if has professions)
                if (widget.gnome.professions.isNotEmpty) ...[
                  const SizedBox(height: 40),
                  _buildProfessionsSection(),
                ],

                // FRIENDS (only if has friends)
                if (widget.gnome.friends.isNotEmpty) ...[
                  const SizedBox(height: 40),
                  _buildFriendsSection(),
                ],

                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageHeader() {
    return ImageHeaderWidget(
      thumbnailUrl: widget.gnome.thumbnail,
      animationController: _animationController,
    );
  }

  Widget _buildTitleSection() {
    return SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
          .animate(
        CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildNameSection(),
              AgeBadgeWidget(age: widget.gnome.age),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNameSection() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.gnome.name,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    return SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
          .animate(
        CurvedAnimation(
          parent: _animationController,
          curve: const Interval(0.1, 1.0, curve: Curves.easeOut),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          StatCardWidget(
            icon: Icons.straighten,
            label: 'HEIGHT',
            value: '${widget.gnome.height.toStringAsFixed(1)} cm',
          ),
          StatCardWidget(
            icon: Icons.scale,
            label: 'WEIGHT',
            value: '${widget.gnome.weight.toStringAsFixed(1)} kg',
          ),
          StatCardWidget(
            icon: Icons.palette,
            label: 'HAIR',
            value: widget.gnome.hairColor,
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionsSection() {
    return SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
          .animate(
        CurvedAnimation(
          parent: _animationController,
          curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProfessionsHeader(),
          const SizedBox(height: 16),
          _buildProfessionsList(),
        ],
      ),
    );
  }

  Widget _buildProfessionsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Professions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        Text(
          '${widget.gnome.professions.length} Total',
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildProfessionsList() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: widget.gnome.professions
          .map((prof) => _buildProfessionChip(prof))
          .toList(),
    );
  }

  Widget _buildProfessionChip(String profession) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.5),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check,
            size: 14,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 6),
          Text(
            profession,
            style: TextStyle(
              color: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.color
                  ?.withValues(alpha: 0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  GnomeEntity? _findGnomeByName(String name, List<GnomeEntity> allGnomos) {
    try {
      return allGnomos.firstWhere(
        (gnome) => gnome.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  void _navigateToFriendDetail(GnomeEntity friend) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return GnomeDetailScreen(gnome: friend);
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.9, end: 1.0).animate(animation),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  Widget _buildFriendsSection() {
    final gnomesAsync = ref.watch(gnomesControllerProvider);

    return SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
          .animate(
        CurvedAnimation(
          parent: _animationController,
          curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
        ),
      ),
      child: gnomesAsync.when(
        loading: () => const SizedBox.shrink(),
        error: (_, __) => const SizedBox.shrink(),
        data: (allGnomos) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFriendsHeader(),
            const SizedBox(height: 16),
            if (allGnomos.isNotEmpty) _buildFriendsList(allGnomos),
          ],
        ),
      ),
    );
  }

  Widget _buildFriendsHeader() {
    return Text(
      'Friends',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }

  Widget _buildFriendsList(List<GnomeEntity> allGnomos) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: widget.gnome.friends.map((friendName) {
          final friendGnome = _findGnomeByName(friendName, allGnomos);
          return FriendCardWidget(
            friendName: friendName,
            friendGnome: friendGnome,
            onTap: friendGnome != null
                ? () => _navigateToFriendDetail(friendGnome)
                : null,
          );
        }).toList(),
      ),
    );
  }
}
