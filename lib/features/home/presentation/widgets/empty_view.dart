import 'package:flutter/material.dart';

class EmptyView extends StatelessWidget {
  final VoidCallback onFilterTap;

  const EmptyView({
    super.key,
    required this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.sentiment_dissatisfied, size: 80, color: Colors.grey),
          const SizedBox(height: 16),
          const Text(
            'No hay gnomos para mostrar',
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 8),
          Text(
            'Intenta ajustar los filtros',
            style: TextStyle(
              color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: onFilterTap,
            icon: const Icon(Icons.tune),
            label: const Text('Editar Filtros'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
