import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';
import 'package:river_pod_notifier/shared/di.dart';

class StreamCounterNotifier extends StreamNotifier<CounterEntity> {
  @override
  Stream<CounterEntity> build() => ref.read(streamProviderUC)();
}

final streamProvider = StreamNotifierProvider<StreamCounterNotifier, CounterEntity>(
        () => StreamCounterNotifier());