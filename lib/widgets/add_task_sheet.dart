import 'package:flutter/material.dart';
import '../models/task.dart';

class AddTaskSheet extends StatefulWidget {
  final void Function(Task task) onSave;
  const AddTaskSheet({super.key, required this.onSave});

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _note = TextEditingController();
  Repeat _repeat = Repeat.none;
  DateTime? _due;

  Future<void> _pickTime() async {
    final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (t == null) return;
    final now = DateTime.now();
    final date = DateTime(now.year, now.month, now.day, t.hour, t.minute);
    setState(() => _due = date);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: 12 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(height: 4, width: 40, margin: const EdgeInsets.only(bottom: 12), decoration: BoxDecoration(color: Colors.grey.shade400, borderRadius: BorderRadius.circular(2))),
            Text('Add Task', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder()),
              validator: (v) => v == null || v.isEmpty ? 'Title required' : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _note,
              decoration: const InputDecoration(labelText: 'Note', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<Repeat>(
                    initialValue: _repeat,
                    decoration: const InputDecoration(labelText: 'Repeat', border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: Repeat.none, child: Text('One-time')),
                      DropdownMenuItem(value: Repeat.daily, child: Text('Daily')),
                      DropdownMenuItem(value: Repeat.weekly, child: Text('Weekly')),
                      DropdownMenuItem(value: Repeat.monthly, child: Text('Monthly')),
                    ],
                    onChanged: (v) => setState(() => _repeat = v ?? Repeat.none),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickTime,
                    icon: const Icon(Icons.alarm),
                    label: Text(_due == null ? 'Pick time' : TimeOfDay.fromDateTime(_due!).format(context)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                if (!_form.currentState!.validate()) return;
                final task = Task(
                  id: DateTime.now().millisecondsSinceEpoch,
                  title: _title.text.trim(),
                  note: _note.text.trim().isEmpty ? null : _note.text.trim(),
                  due: _due,
                  repeat: _repeat,
                );
                widget.onSave(task);
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
