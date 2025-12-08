enum TodoPriority { low, medium, high }

class Todo {
  final String id;
  final String title;
  final bool isDone;
  final TodoPriority priority;

  Todo({
    required this.id,
    required this.title,
    this.isDone = false,
    this.priority = TodoPriority.medium,
  });

  Todo copyWith({
    String? id,
    String? title,
    bool? isDone,
    TodoPriority? priority,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      priority: priority ?? this.priority,
    );
  }
}