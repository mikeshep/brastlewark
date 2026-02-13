import 'package:flutter/material.dart';
import 'package:brastlewark/core/extensions/build_context_extensions.dart';

class FilterActionButtons extends StatelessWidget {
  const FilterActionButtons({
    super.key,
    required this.filteredCount,
    required this.onReset,
    required this.onApply,
  });

  final int filteredCount;
  final VoidCallback onReset;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: onReset,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Theme.of(context).colorScheme.outline),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                context.l10n.reset,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: onApply,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('${context.l10n.apply} ($filteredCount)'),
            ),
          ),
        ],
      ),
    );
  }
}
