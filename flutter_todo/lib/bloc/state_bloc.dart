import 'package:flutter_todo/domain/model/data_classes/todo.dart';

class TodoState {
  final List<Todo> todos;
  final String? errorMessage; 

  const TodoState({
    required this.todos,
    this.errorMessage,
  });

  factory TodoState.initial() => const TodoState(
        todos: [],
        errorMessage: null,
      );

  TodoState copyWith({
    List<Todo>? todos,
    String? errorMessage,
  }) {
    return TodoState(
      todos: todos ?? this.todos,
      errorMessage: errorMessage,
    );
  }
}

