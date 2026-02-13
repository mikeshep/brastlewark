import 'package:flutter/material.dart';

class SettingsFooter extends StatelessWidget {
  const SettingsFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Center(
      child: Column(
        children: [
          Text('MANAGED BY THE HIGH COUNCIL OF BRASTLEWARK',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 11,
                  color: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.color
                      ?.withValues(alpha: 0.45))),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.public, size: 18,
                  color: primary.withValues(alpha: 0.9)),
              const SizedBox(width: 8),
              Icon(Icons.terrain, size: 18,
                  color: primary.withValues(alpha: 0.9)),
              const SizedBox(width: 8),
              Icon(Icons.cases, size: 18,
                  color: primary.withValues(alpha: 0.9)),
            ],
          ),
        ],
      ),
    );
  }
}
