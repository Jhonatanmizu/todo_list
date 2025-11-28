import 'package:alarm/alarm.dart';
import 'package:flutter/material.dart';
import 'package:todo_list/views/todo_list_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Alarm.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo list flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TodoListView(),
    );
  }
}
