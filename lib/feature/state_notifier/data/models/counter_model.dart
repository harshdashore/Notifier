import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';

class CounterModel extends CounterEntity {
  CounterModel(super.value);

  factory CounterModel.fromEntity(CounterEntity e) => CounterModel(e.value);
}