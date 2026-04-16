import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:river_pod_notifier/feature/AsyncNotifier/presentation/pages/async_notifier_page.dart';
import 'package:river_pod_notifier/feature/change_notifier/presentation/pages/change_notifier_page.dart';
import 'package:river_pod_notifier/feature/home/presentation/pages/home_page.dart';
import 'package:river_pod_notifier/feature/notifier/presentation/pages/notifier_page.dart';
import 'package:river_pod_notifier/feature/state_notifier/presentation/pages/state_notifier_page.dart';
import 'package:river_pod_notifier/feature/stream_notifier/presentation/pages/stream_notifier_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, __) => const HomePage()),
      GoRoute(path: '/state', builder: (_, __) => const StateNotifierPage()),
      GoRoute(path: '/change', builder: (_, __) => const ChangeNotifierPage()),
      GoRoute(path: '/notifier', builder: (_, __) => const NotifierPage()),
      GoRoute(path: '/async', builder: (_, __) => const AsyncNotifierPage()),
      GoRoute(path: '/stream', builder: (_, __) => const StreamNotifierPage()),
    ],
  );
});
