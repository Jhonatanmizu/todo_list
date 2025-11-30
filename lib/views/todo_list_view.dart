import 'package:flutter/material.dart';
import 'package:todo_list/models/todo.dart';
import 'package:todo_list/repositories/todo_repository.dart';
import 'package:todo_list/widgets/todo_list_footer.dart';
import 'package:todo_list/widgets/todo_list_item.dart';

class TodoListView extends StatefulWidget {
  const TodoListView({super.key});

  @override
  State<TodoListView> createState() => _TodoListViewState();
}

class _TodoListViewState extends State<TodoListView> {
  List<Todo> todoItems = [];
  String? errorMessage;

  final TextEditingController todoItemController = TextEditingController();
  final TodoRepository todoRepository = TodoRepository();

  final ButtonStyle style = ElevatedButton.styleFrom(
    minimumSize: const Size.fromHeight(40),
  );

  @override
  void initState() {
    super.initState();
    final retrievedTodoList = todoRepository.loadTodoItems();
    retrievedTodoList.then((loadedItems) {
      setState(() {
        todoItems = loadedItems;
      });
    });
  }

  void onPressed() {
    String todoItem = todoItemController.text;
    if (todoItem.isEmpty) {
      setErrorMessage();
      return;
    }
    final newTodo = Todo(title: todoItem, createdAt: DateTime.now());
    setState(() {
      todoItems.add(newTodo);
    });
    todoRepository.saveTodoList(todoItems);
    todoItemController.clear();
    clearErrorMessage();
  }

  void onSubmitted(String value) {
    if (value.isEmpty) {
      setErrorMessage();
      return;
    }
    final newTodo = Todo(title: value, createdAt: DateTime.now());
    setState(() {
      todoItems.add(newTodo);
    });
    todoRepository.saveTodoList(todoItems);
    todoItemController.clear();
    clearErrorMessage();
  }

  void clearTodoList() async {
    await todoRepository.clearTodoItems();
    setState(() {
      todoItems.clear();
    });
  }

  void deleteTodoItem(Todo todoToDelete) async {
    await todoRepository.deleteTodoItem(todoToDelete);
    setState(() {
      todoItems.removeWhere(
        (item) =>
            item.title == todoToDelete.title &&
            item.createdAt == todoToDelete.createdAt,
      );
    });
  }

  void editTodoItem(Todo todoToEdit) async {
    todoItemController.text = todoToEdit.title;
    setState(() {
      todoItems.remove(todoToEdit);
    });
    await todoRepository.deleteTodoItem(todoToEdit);
  }

  void setErrorMessage() {
    setState(() {
      errorMessage = "This field is required";
    });
  }

  void clearErrorMessage() {
    if (errorMessage == null) return;
    setState(() {
      errorMessage = null;
    });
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
              decoration: InputDecoration(
                hintText: 'Enter your todo item',
                label: const Text('Todo Item'),
                // errorText: "This field is required",
                border: const OutlineInputBorder(),
                errorText: errorMessage,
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
                      onDelete: () => {deleteTodoItem(item)},
                      onEdit: () {
                        editTodoItem(item);
                      },
                    ),
                ],
              ),
            ),
            TodoListFooter(todoItems: todoItems, clearTodoList: clearTodoList),
          ],
        ),
      ),
    );
  }
}
