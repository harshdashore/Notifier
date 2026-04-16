import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Providers')),
      body: ListView(
        children: [
          ListTile(title: const Text('StateNotifier'), onTap: () => context.push('/state')),
          ListTile(title: const Text('ChangeNotifier'), onTap: () => context.push('/change')),
          ListTile(title: const Text('Notifier'), onTap: () => context.push('/notifier')),
          ListTile(title: const Text('AsyncNotifier'), onTap: () => context.push('/async')),
          ListTile(title: const Text('StreamNotifier'), onTap: () => context.push('/stream')),
        ],
      ),
    );
  }
}