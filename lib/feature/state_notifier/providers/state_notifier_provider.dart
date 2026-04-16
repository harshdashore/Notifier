import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';
import 'package:river_pod_notifier/shared/di.dart';

class CounterStateNotifier extends StateNotifier<CounterEntity> {
  CounterStateNotifier(this.ref) : super(ref.read(initialProvider)());
  final Ref ref;

  void increment() => state = ref.read(incrementProvider)(state);
}

final stateNotifierProvider =
StateNotifierProvider<CounterStateNotifier, CounterEntity>((ref) => CounterStateNotifier(ref));
