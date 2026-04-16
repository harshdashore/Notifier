import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';
import 'package:river_pod_notifier/shared/di.dart';

class AsyncCounter extends AsyncNotifier<CounterEntity> {
  @override
  Future<CounterEntity> build() => ref.read(asyncProviderUC)();

  Future<void> increment() async {
    state = const AsyncLoading();
    final value = await ref.read(asyncProviderUC)();
    state = AsyncData(CounterEntity(value.value + 1));
  }
}

final asyncProvider =
AsyncNotifierProvider<AsyncCounter, CounterEntity>(() => AsyncCounter());