import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod_notifier/feature/AsyncNotifier/providers/async_notifier_provider.dart';

class AsyncNotifierPage extends ConsumerWidget {
  const AsyncNotifierPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(asyncProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('AsyncNotifier')),
      body: Center(
        child: async.when(
          data: (d) => Text('Value: ${d.value}'),
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text('$e'),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(asyncProvider.notifier).increment(),
        child: const Icon(Icons.add),
      ),
    );
  }
}