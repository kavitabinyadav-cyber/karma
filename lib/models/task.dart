import 'package:hive/hive.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
enum Repeat {
  @HiveField(0)
  none,
  @HiveField(1)
  daily,
  @HiveField(2)
  weekly,
  @HiveField(3)
  monthly,
}

@HiveType(typeId: 1)
class Task extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String? note;

  @HiveField(3)
  DateTime? due;

  @HiveField(4)
  Repeat repeat;

  @HiveField(5)
  bool done;

  @HiveField(6)
  DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.note,
    this.due,
    this.repeat = Repeat.none,
    this.done = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}
