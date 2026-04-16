import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod_notifier/feature/stream_notifier/providers/stream_notifier_provider.dart';

class StreamNotifierPage extends ConsumerWidget {
  const StreamNotifierPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stream = ref.watch(streamProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('StreamNotifier')),
      body: Center(
        child: stream.when(
          data: (d) => Text('Value: ${d.value}'),
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text('$e'),
        ),
      ),
    );
  }
}