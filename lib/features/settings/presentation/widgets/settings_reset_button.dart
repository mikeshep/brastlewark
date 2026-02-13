import 'package:flutter/material.dart';

class SettingsResetButton extends StatelessWidget {
  const SettingsResetButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: const Color(0xFFFFEEEF),
          foregroundColor: const Color(0xFFFF6B6B),
          side: BorderSide.none,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: const Text('Reset All App Data',
            style: TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }
}
