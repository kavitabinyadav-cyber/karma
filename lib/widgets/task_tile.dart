import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskTile({super.key, required this.task, required this.onToggle, required this.onDelete});

  String _repeatLabel(Repeat r) {
    switch (r) {
      case Repeat.daily:
        return '• Daily';
      case Repeat.weekly:
        return '• Weekly';
      case Repeat.monthly:
        return '• Monthly';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final dueStr = task.due != null
        ? ' • ${TimeOfDay.fromDateTime(task.due!).format(context)}'
        : '';
    return Dismissible(
      key: ValueKey(task.id),
      background: Container(color: Colors.redAccent),
      onDismissed: (_) => onDelete(),
      child: ListTile(
        leading: Checkbox(value: task.done, onChanged: (_) => onToggle()),
        title: Text(task.title,
            style: TextStyle(
              decoration: task.done ? TextDecoration.lineThrough : null,
            )),
        subtitle: Text('${_repeatLabel(task.repeat)}$dueStr'),
        trailing: const Icon(Icons.arrow_right),
      ),
    );
  }
}
