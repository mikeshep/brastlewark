import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:flutter/material.dart';

class FriendCardWidget extends StatelessWidget {
  final String friendName;
  final GnomeEntity? friendGnome;
  final VoidCallback? onTap;

  const FriendCardWidget({
    super.key,
    required this.friendName,
    this.friendGnome,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 20),
        child: Column(
          children: [
            _buildAvatar(context),
            const SizedBox(height: 12),
            _buildName(context),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.5),
          width: 2,
        ),
      ),
      child: friendGnome != null
          ? _buildFriendAvatar()
          : _buildFallbackAvatar(context),
    );
  }

  Widget _buildFriendAvatar() {
    return ClipOval(
      child: CircleAvatar(
        radius: 40,
        backgroundImage: NetworkImage(friendGnome!.thumbnail),
        onBackgroundImageError: (_, __) {},
      ),
    );
  }

  Widget _buildFallbackAvatar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A3C34),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          Icons.person,
          size: 40,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }

  Widget _buildName(BuildContext context) {
    return SizedBox(
      width: 80,
      child: Text(
        friendName,
        textAlign: TextAlign.center,
        overflow: TextOverflow.ellipsis,
        maxLines: 2,
        style: TextStyle(
          color: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.color
              ?.withValues(alpha: 0.7),
          fontSize: 11,
        ),
      ),
    );
  }
}
