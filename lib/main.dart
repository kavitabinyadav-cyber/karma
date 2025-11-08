import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'models/task.dart';
import 'providers/task_provider.dart';
import 'screens/home_screen.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(RepeatAdapter());
  Hive.registerAdapter(TaskAdapter());
  await NotificationService.I.init();

  final tasks = TaskProvider();
  await tasks.init();

  runApp(
    ChangeNotifierProvider(create: (_) => tasks, child: const KarmaApp()),
  );
}

class KarmaApp extends StatelessWidget {
  const KarmaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KarmaList',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const HomeScreen(),
    );
  }
}
