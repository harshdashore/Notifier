import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';

abstract class CounterRepository {
  CounterEntity getInitial();
  CounterEntity increment(CounterEntity e);
  Future<CounterEntity> fetchAsync();
  Stream<CounterEntity> stream();
}