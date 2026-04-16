import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/repositories/counter_repository.dart';

class IncrementCounter {
  final CounterRepository repo;
  IncrementCounter(this.repo);
  CounterEntity call(CounterEntity e) => repo.increment(e);
}