import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/task_tile.dart';
import '../models/task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Repeat? _filter;

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<TaskProvider>();
    final tasks = prov.filtered(_filter);

    return Scaffold(
      appBar: AppBar(
        title: const Text('KarmaList 💫'),
        actions: [
          PopupMenuButton<Repeat?>(
            onSelected: (v) => setState(() => _filter = v),
            itemBuilder: (context) => const [
              PopupMenuItem(value: null, child: Text('All')),
              PopupMenuItem(value: Repeat.daily, child: Text('Daily')),
              PopupMenuItem(value: Repeat.weekly, child: Text('Weekly')),
              PopupMenuItem(value: Repeat.monthly, child: Text('Monthly')),
              PopupMenuItem(value: Repeat.none, child: Text('One-time')),
            ],
          ),
        ],
      ),
      body: tasks.isEmpty
          ? const Center(child: Text('No tasks yet. Tap + to add.'))
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (_, i) => TaskTile(
                task: tasks[i],
                onToggle: () => prov.toggle(tasks[i]),
                onDelete: () => prov.remove(tasks[i]),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => AddTaskSheet(onSave: (t) => prov.add(t)),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
