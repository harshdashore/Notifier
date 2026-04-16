import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:river_pod_notifier/feature/state_notifier/domain/entities/counter_entity.dart';
import 'package:river_pod_notifier/shared/di.dart';

class CounterChangeNotifier extends ChangeNotifier {
  final Ref ref;
  CounterChangeNotifier(this.ref);

  CounterEntity state = CounterEntity(0);

  void increment() {
    state = ref.read(incrementProvider)(state);
    notifyListeners();
  }
}

final changeNotifierProvider =
ChangeNotifierProvider((ref) => CounterChangeNotifier(ref));