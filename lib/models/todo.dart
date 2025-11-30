import 'dart:convert';

class Todo {
  Todo({required this.title, this.createdAt});

  final String title;
  final DateTime? createdAt;

  Map<String, dynamic> toMap() {
    return {'title': title, 'createdAt': createdAt?.toIso8601String()};
  }

  String toJson() => jsonEncode(toMap());

  factory Todo.fromJson(String source) {
    final data = jsonDecode(source);
    return Todo(
      title: data['title'],
      createdAt: data['createdAt'] != null
          ? DateTime.parse(data['createdAt'])
          : null,
    );
  }
}
