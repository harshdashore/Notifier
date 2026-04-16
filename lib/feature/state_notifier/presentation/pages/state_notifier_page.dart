import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod_notifier/feature/state_notifier/providers/state_notifier_provider.dart';

class StateNotifierPage extends ConsumerWidget {
  const StateNotifierPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(stateNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('StateNotifier')),
      body: Center(child: Text('Value: ${state.value}')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(stateNotifierProvider.notifier).increment(),
        child: const Icon(Icons.add),
      ),
    );
  }
}