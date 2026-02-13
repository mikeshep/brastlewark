import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/gnome_detail_controller.dart';

class GnomeDetailScreen extends ConsumerWidget {
  const GnomeDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gnomeDetailState = ref.watch(gnomeDetailControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('GnomeDetail Feature'),
      ),
      body: gnomeDetailState.when(
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return ListTile(
              title: Text(item.name),
              subtitle: Text(item.id),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(gnomeDetailControllerProvider.notifier).refresh(); // Or specialized method
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
