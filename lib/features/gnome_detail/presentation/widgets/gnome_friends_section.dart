import 'package:brastlewark/features/gnome_detail/presentation/screens/gnome_detail_screen.dart';
import 'package:brastlewark/features/gnome_detail/presentation/widgets/friend_card_widget.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/home/presentation/controllers/gnome_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GnomeFriendsSection extends ConsumerWidget {
  const GnomeFriendsSection({
    super.key,
    required this.friends,
    required this.animationController,
  });

  final List<String> friends;
  final AnimationController animationController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gnomesAsync = ref.watch(gnomesControllerProvider);

    return SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
          .animate(
        CurvedAnimation(
          parent: animationController,
          curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
        ),
      ),
      child: gnomesAsync.when(
        loading: () => const SizedBox.shrink(),
        error: (_, _) => const SizedBox.shrink(),
        data: (allGnomos) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Friends',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 16),
            if (allGnomos.isNotEmpty) _buildFriendsList(context, allGnomos),
          ],
        ),
      ),
    );
  }

  Widget _buildFriendsList(BuildContext context, List<GnomeEntity> allGnomos) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: friends.map((friendName) {
          final friendGnome = _findGnomeByName(friendName, allGnomos);
          return FriendCardWidget(
            friendName: friendName,
            friendGnome: friendGnome,
            onTap: friendGnome != null
                ? () => _navigateToFriendDetail(context, friendGnome)
                : null,
          );
        }).toList(),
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

  void _navigateToFriendDetail(BuildContext context, GnomeEntity friend) {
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
}
