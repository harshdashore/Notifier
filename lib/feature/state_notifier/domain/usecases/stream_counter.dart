import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/repositories/counter_repository.dart';

class StreamCounter {
  final CounterRepository repo;
  StreamCounter(this.repo);
  Stream<CounterEntity> call() => repo.stream();
}