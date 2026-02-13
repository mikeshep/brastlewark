import 'package:brastlewark/features/gnome_detail/presentation/widgets/stat_card_widget.dart';
import 'package:flutter/material.dart';

class GnomeStatsSection extends StatelessWidget {
  const GnomeStatsSection({
    super.key,
    required this.height,
    required this.weight,
    required this.hairColor,
    required this.animationController,
  });

  final double height;
  final double weight;
  final String hairColor;
  final AnimationController animationController;

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
          .animate(
        CurvedAnimation(
          parent: animationController,
          curve: const Interval(0.1, 1.0, curve: Curves.easeOut),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          StatCardWidget(
            icon: Icons.straighten,
            label: 'HEIGHT',
            value: '${height.toStringAsFixed(1)} cm',
          ),
          StatCardWidget(
            icon: Icons.scale,
            label: 'WEIGHT',
            value: '${weight.toStringAsFixed(1)} kg',
          ),
          StatCardWidget(
            icon: Icons.palette,
            label: 'HAIR',
            value: hairColor,
          ),
        ],
      ),
    );
  }
}
