import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';
import 'package:river_pod_notifier/shared/di.dart';

enum ActivityStatus { idle, loading, success, error }

class ActivityState {
  final ActivityStatus status;
  ActivityState({required this.status});
}

class CounterNotifier extends Notifier<CounterEntity> {
  @override
  CounterEntity build() => ref.read(initialProvider)();

  void increment() => state = ref.read(incrementProvider)(state);
}

final counterProvider =
NotifierProvider<CounterNotifier, CounterEntity>(() => CounterNotifier());

// final counterFamilyProvider = NotifierProvider.autoDispose
//     .family<CounterNotifier, CounterEntity, int>(() => CounterNotifier());

class ActivityNotifier extends Notifier<ActivityState> {
  @override
  ActivityState build() => ActivityState(status: ActivityStatus.idle);

  Future<void> load() async {
    state = ActivityState(status: ActivityStatus.loading);
    await Future.delayed(const Duration(seconds: 2));
    state = ActivityState(status: ActivityStatus.success);
  }
}

final activityProvider =
NotifierProvider<ActivityNotifier, ActivityState>(() => ActivityNotifier());
