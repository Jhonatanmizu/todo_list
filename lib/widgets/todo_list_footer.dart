import 'package:flutter/material.dart';

class TodoListFooter extends StatelessWidget {
  const TodoListFooter({
    super.key,
    required this.todoItems,
    required this.clearTodoList,
  });

  final List todoItems;
  final VoidCallback clearTodoList;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Total Todo Items: ${todoItems.length}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        ElevatedButton(
          onPressed: clearTodoList,
          child: Text(
            "Clear All",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
