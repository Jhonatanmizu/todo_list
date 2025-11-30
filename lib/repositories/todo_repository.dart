import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_list/models/todo.dart';

class TodoRepository {
  final Future<SharedPreferencesWithCache> _prefs =
      SharedPreferencesWithCache.create(
        cacheOptions: const SharedPreferencesWithCacheOptions(
          allowList: <String>{'todoItems'},
        ),
      );

  Future<void> saveTodoList(List<Todo> todoItems) async {
    final SharedPreferencesWithCache prefs = await _prefs;
    List<String> storedList = todoItems.map((item) => item.toJson()).toList();
    await prefs.setStringList('todoItems', storedList);
  }

  Future<void> saveTodoItem(Todo newTodo) async {
    final SharedPreferencesWithCache prefs = await _prefs;
    List<String> storedList = prefs.getStringList('todoItems') ?? [];
    await prefs.setStringList('todoItems', storedList);
  }

  Future<List<Todo>> loadTodoItems() async {
    final SharedPreferencesWithCache prefs = await _prefs;
    List<String> storedList = prefs.getStringList('todoItems') ?? [];
    return storedList.map((item) => Todo.fromJson(item)).toList();
  }

  Future<void> deleteTodoItem(Todo todoToDelete) async {
    final SharedPreferencesWithCache prefs = await _prefs;
    List<String> storedList = prefs.getStringList('todoItems') ?? [];

    storedList.removeWhere((item) {
      final todo = Todo.fromJson(item);
      return todo.title == todoToDelete.title &&
          todo.createdAt == todoToDelete.createdAt;
    });

    await prefs.setStringList('todoItems', storedList);
  }

  Future<void> clearTodoItems() async {
    final SharedPreferencesWithCache prefs = await _prefs;
    return prefs.remove('todoItems');
  }
}
