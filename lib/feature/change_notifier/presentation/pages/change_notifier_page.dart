import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod_notifier/feature/change_notifier/providers/change_notifier_provider.dart';

class ChangeNotifierPage extends ConsumerWidget {
  const ChangeNotifierPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(changeNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('ChangeNotifier')),
      body: Center(child: Text('Value: ${notifier.state.value}')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ref.read(changeNotifierProvider).increment(),
        child: const Icon(Icons.add),
      ),
    );
  }
}