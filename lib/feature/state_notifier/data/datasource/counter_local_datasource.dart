import 'package:river_pod_notifier/feature/state_notifier/data/models/counter_model.dart';

class CounterLocalDataSource {
  CounterModel getInitial() => CounterModel(0);

  CounterModel increment(CounterModel m) => CounterModel(m.value + 1);

  Future<CounterModel> fetchAsync() async {
    await Future.delayed(const Duration(seconds: 1));
    return CounterModel(0);
  }

  Stream<CounterModel> stream() async* {
    int i = 0;
    while (true) {
      await Future.delayed(const Duration(seconds: 1));
      yield CounterModel(i++);
    }
  }
}