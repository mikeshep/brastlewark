import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:brastlewark/features/home/domain/entities/gnome_entity.dart';
import 'package:brastlewark/features/gnome_detail/presentation/widgets/image_header_widget.dart';
import 'package:brastlewark/features/gnome_detail/presentation/widgets/gnome_title_section.dart';
import 'package:brastlewark/features/gnome_detail/presentation/widgets/gnome_stats_section.dart';
import 'package:brastlewark/features/gnome_detail/presentation/widgets/gnome_professions_section.dart';
import 'package:brastlewark/features/gnome_detail/presentation/widgets/gnome_friends_section.dart';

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
    final gnome = widget.gnome;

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
      body: SingleChildScrollView(
        child: Column(
          children: [
            ImageHeaderWidget(
              thumbnailUrl: gnome.thumbnail,
              animationController: _animationController,
            ),
            Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GnomeTitleSection(
                    name: gnome.name,
                    age: gnome.age,
                    animationController: _animationController,
                  ),
                  const SizedBox(height: 32),
                  GnomeStatsSection(
                    height: gnome.height,
                    weight: gnome.weight,
                    hairColor: gnome.hairColor,
                    animationController: _animationController,
                  ),
                  if (gnome.professions.isNotEmpty) ...[
                    const SizedBox(height: 40),
                    GnomeProfessionsSection(
                      professions: gnome.professions,
                      animationController: _animationController,
                    ),
                  ],
                  if (gnome.friends.isNotEmpty) ...[
                    const SizedBox(height: 40),
                    GnomeFriendsSection(
                      friends: gnome.friends,
                      animationController: _animationController,
                    ),
                  ],
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
