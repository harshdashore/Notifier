import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:river_pod_notifier/feature/state_notifier/data/datasource/counter_local_datasource.dart';
import 'package:river_pod_notifier/feature/state_notifier/data/repositories/counter_repository_impl.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/usecases/fetch_async.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/usecases/get_initial.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/usecases/increament_counter.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/usecases/stream_counter.dart';

final dsProvider = Provider((ref) => CounterLocalDataSource());

final repoProvider = Provider((ref) {
  return CounterRepositoryImpl(ref.read(dsProvider));
});

final initialProvider = Provider((ref) => GetInitial(ref.read(repoProvider)));
final incrementProvider = Provider((ref) => IncrementCounter(ref.read(repoProvider)));
final asyncProviderUC = Provider((ref) => FetchAsync(ref.read(repoProvider)));
final streamProviderUC = Provider((ref) => StreamCounter(ref.read(repoProvider)));
