import 'package:river_pod_notifier/feature/state_notifier/data/datasource/counter_local_datasource.dart';
import 'package:river_pod_notifier/feature/state_notifier/data/models/counter_model.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/repositories/counter_repository.dart';

class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource ds;
  CounterRepositoryImpl(this.ds);

  @override
  CounterEntity getInitial() => ds.getInitial();

  @override
  CounterEntity increment(CounterEntity e) =>
      ds.increment(CounterModel.fromEntity(e));

  @override
  Future<CounterEntity> fetchAsync() => ds.fetchAsync();

  @override
  Stream<CounterEntity> stream() => ds.stream();
}
