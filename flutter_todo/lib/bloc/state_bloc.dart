import 'package:flutter_todo/domain/model/data_classes/todo.dart';

class TodoState {
  final List<Todo> todos;

  const TodoState({required this.todos});

  factory TodoState.initial() => const TodoState(todos: []);

  TodoState copyWith({List<Todo>? todos}) {
    return TodoState(
      todos: todos ?? this.todos,
    );
  }
}
