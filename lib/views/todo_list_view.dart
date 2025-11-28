import 'package:flutter/material.dart';
import 'package:todo_list/models/todo.dart';
import 'package:todo_list/widgets/todo_list_item.dart';

class TodoListView extends StatefulWidget {
  const TodoListView({super.key});

  @override
  State<TodoListView> createState() => _TodoListViewState();
}

class _TodoListViewState extends State<TodoListView> {
  List<Todo> todoItems = [];

  final TextEditingController todoItemController = TextEditingController();

  final ButtonStyle style = ElevatedButton.styleFrom(
    minimumSize: const Size.fromHeight(40),
  );

  void onPressed() {
    String todoItem = todoItemController.text;
    if (todoItem.isEmpty) {
      return;
    }
    final newTodo = Todo(title: todoItem, createdAt: DateTime.now());
    setState(() {
      todoItems.add(newTodo);
    });
    todoItemController.clear();
  }

  void onSubmitted(String value) {
    final newTodo = Todo(title: value, createdAt: DateTime.now());
    setState(() {
      todoItems.add(newTodo);
    });
    todoItemController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Todo List',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: todoItemController,
              decoration: const InputDecoration(
                hintText: 'Enter your todo item',
                label: Text('Todo Item'),
                // errorText: "This field is required",
                border: OutlineInputBorder(),
              ),
              onSubmitted: onSubmitted,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onPressed,
              style: style,
              child: Text(
                "Save Todo Item",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (var item in todoItems)
                    TodoListItem(
                      todoText: item.title,
                      createdAt: item.createdAt,
                      onDelete: () => setState(() {
                        todoItems.remove(item);
                      }),
                      onEdit: () {
                        todoItemController.text = item.title;
                        setState(() {
                          todoItems.remove(item);
                        });
                      },
                    ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Todo Items: ${todoItems.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      todoItems.clear();
                    });
                  },
                  child: Text(
                    "Clear All",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
