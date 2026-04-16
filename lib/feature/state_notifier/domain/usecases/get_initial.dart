import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/repositories/counter_repository.dart';

class GetInitial {
  final CounterRepository repo;
  GetInitial(this.repo);
  CounterEntity call() => repo.getInitial();
}