abstract class TodoEvent {}

class AddTodo extends TodoEvent {
  final String title;
  AddTodo(this.title);
}

class ToggleTodo extends TodoEvent {
  final String id;
  ToggleTodo(this.id);
}

class DeleteTodo extends TodoEvent {
  final String id;
  DeleteTodo(this.id);
}

class EditTodo extends TodoEvent {
  final String id;
  final String newTitle;
  EditTodo({
    required this.id,
    required this.newTitle,
  });
}
