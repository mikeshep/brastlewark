import 'package:brastlewark/features/gnome_detail/presentation/widgets/age_badge_widget.dart';
import 'package:flutter/material.dart';

class GnomeTitleSection extends StatelessWidget {
  const GnomeTitleSection({
    super.key,
    required this.name,
    required this.age,
    required this.animationController,
  });

  final String name;
  final int age;
  final AnimationController animationController;

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
          .animate(
        CurvedAnimation(parent: animationController, curve: Curves.easeOut),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  name,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                    height: 1.2,
                  ),
                ),
              ),
              AgeBadgeWidget(age: age),
            ],
          ),
        ],
      ),
    );
  }
}
