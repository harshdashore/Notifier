import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/repositories/counter_repository.dart';

class FetchAsync {
  final CounterRepository repo;
  FetchAsync(this.repo);
  Future<CounterEntity> call() => repo.fetchAsync();
}