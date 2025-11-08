import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';
import '../services/notification_service.dart';

class TaskProvider extends ChangeNotifier {
  static const boxName = 'tasks';
  late Box<Task> _box;

  List<Task> get all => _box.values.toList()
    ..sort((a, b) => (a.due ?? DateTime(9999)).compareTo(b.due ?? DateTime(9999)));

  Future<void> init() async {
    _box = await Hive.openBox<Task>(boxName);
  }

  Future<void> add(Task t) async {
    await _box.put(t.id, t);
    await _schedule(t);
    notifyListeners();
  }

  Future<void> toggle(Task t) async {
    t.done = !t.done;
    await t.save();
    if (t.done) await NotificationService.I.cancel(t.id);
    notifyListeners();
  }

  Future<void> remove(Task t) async {
    await NotificationService.I.cancel(t.id);
    await t.delete();
    notifyListeners();
  }

  List<Task> filtered(Repeat? r) =>
      r == null ? all : all.where((t) => t.repeat == r).toList();

  Future<void> _schedule(Task t) async {
    if (t.due == null) return;
    DateTimeComponents? comp;
    switch (t.repeat) {
      case Repeat.none:
        comp = null;
        break;
      case Repeat.daily:
        comp = DateTimeComponents.time;
        break;
      case Repeat.weekly:
        comp = DateTimeComponents.dayOfWeekAndTime;
        break;
      case Repeat.monthly:
        comp = DateTimeComponents.dayOfMonthAndTime;
        break;
    }
    await NotificationService.I.schedule(
      id: t.id,
      title: 'KarmaList',
      body: t.title,
      when: t.due!,
      repeat: comp,
    );
  }
}
