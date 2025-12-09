import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_todo/bloc/event_bloc.dart';
import 'package:flutter_todo/bloc/state_bloc.dart';
import 'package:flutter_todo/domain/model/data_classes/todo.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoState.initial()) {
    on<AddTodo>(_onAddTodo);
    on<ToggleTodo>(_onToggleTodo);
    on<DeleteTodo>(_onDeleteTodo);
    on<EditTodo>(_onEditTodo);
    on<ChangePriority>(_onChangePriority);
    on<ClearCompleted>(_onClearCompleted);
    on<SortTodos>(_onSortTodos);
  }

  List<Todo> _sorted(List<Todo> list) {
    final copy = List<Todo>.from(list);

    int priorityValue(TodoPriority p) {
      switch (p) {
        case TodoPriority.high:
          return 0;
        case TodoPriority.medium:
          return 1;
        case TodoPriority.low:
          return 2;
      }
    }

    copy.sort((a, b) {
      // 1. incomplete before complete
      if (a.isDone != b.isDone) {
        return a.isDone ? 1 : -1;
      }

      // 2. higher priority first
      final pa = priorityValue(a.priority);
      final pb = priorityValue(b.priority);
      if (pa != pb) {
        return pa - pb;
      }

      // 3. alphabetical by title
      return a.title.toLowerCase().compareTo(b.title.toLowerCase());
    });

    return copy;
  }

  void _onAddTodo(AddTodo event, Emitter<TodoState> emit) {
    if (state.todos.any((todo) => todo.title == event.title)) {
      emit(
        state.copyWith(errorMessage: "Task '${event.title}' already exists"),
      );
      return;
    }
    final newTodo = Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: event.title,
    );

    final updatedList = [...state.todos, newTodo];
    emit(state.copyWith(todos: updatedList));
  }

  void _onToggleTodo(ToggleTodo event, Emitter<TodoState> emit) {
    final updatedList = state.todos.map((todo) {
      if (todo.id == event.id) {
        return todo.copyWith(isDone: !todo.isDone);
      }
      return todo;
    }).toList();

    emit(state.copyWith(todos: updatedList));
  }

  void _onDeleteTodo(DeleteTodo event, Emitter<TodoState> emit) {
    final updatedList = state.todos
        .where((todo) => todo.id != event.id)
        .toList();

    emit(state.copyWith(todos: updatedList));
  }

  void _onEditTodo(EditTodo event, Emitter<TodoState> emit) {
    final isDone = state.todos.any((t) => t.id == event.id && t.isDone);
    if (isDone) {
      return;
    }
    if (state.todos.any(
      (t) =>
          t.id != event.id &&
          t.title.toLowerCase() == event.newTitle.toLowerCase(),
    )) {
      emit(
        state.copyWith(errorMessage: "Task '${event.newTitle}' already exists"),
      );
      return;
    }
    final updatedList = state.todos.map((todo) {
    if (todo.id == event.id) {
      return todo.copyWith(title: event.newTitle);
    }
      return todo;
    }).toList();

    emit(state.copyWith(todos: updatedList));
  }

  void _onChangePriority(ChangePriority event, Emitter<TodoState> emit) {
    final isDone = state.todos.any((t) => t.id == event.id && t.isDone);
    if (isDone) {
      return;
    }

    final updatedList = state.todos.map((todo) {
      if (todo.id == event.id) {
        return todo.copyWith(priority: event.priority);
      }
      return todo;
    }).toList();

    emit(state.copyWith(todos: updatedList, errorMessage: null));
  }

  void _onClearCompleted(ClearCompleted event, Emitter<TodoState> emit) {
    final updatedList = state.todos.where((t) => !t.isDone).toList();
    emit(state.copyWith(todos: updatedList));
  }

  void _onSortTodos(SortTodos event, Emitter<TodoState> emit) {
    final sorted = _sorted(state.todos);
    emit(state.copyWith(todos: sorted, errorMessage: null));
  }
}
