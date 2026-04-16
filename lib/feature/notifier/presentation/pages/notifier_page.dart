import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod_notifier/feature/notifier/providers/notifier_provider.dart';

class NotifierPage extends ConsumerWidget {
  const NotifierPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(counterProvider);
    final activity = ref.watch(activityProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Notifier')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Value: ${notifier.value}'),
          Text('Activity: ${activity.status}'),
          ElevatedButton(
            onPressed: () => ref.read(counterProvider.notifier).increment(),
            child: const Text('Increment'),
          ),
          ElevatedButton(
            onPressed: () => ref.read(activityProvider.notifier).load(),
            child: const Text('Load Activity'),
          ),
        ],
      ),
    );
  }
}