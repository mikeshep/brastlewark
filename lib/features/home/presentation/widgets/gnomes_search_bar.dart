import 'package:flutter/material.dart';
import 'package:brastlewark/core/extensions/build_context_extensions.dart';

class GnomesSearchBar extends StatelessWidget {
  const GnomesSearchBar({
    super.key,
    required this.controller,
    required this.isVisible,
    required this.onChanged,
  });

  final TextEditingController controller;
  final bool isVisible;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: isVisible ? 70 : 0,
      child: isVisible
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                controller: controller,
                autocorrect: false,
                enableSuggestions: false,
                onChanged: onChanged,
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
            )
          : null,
    );
  }
}
