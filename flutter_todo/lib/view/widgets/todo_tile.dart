
import 'package:flutter/material.dart';
import 'package:flutter_todo/domain/model/data_classes/todo.dart';


class TodoTile extends StatelessWidget {
  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onEdit;
  final void Function(TodoPriority) onChangePriority;

  const TodoTile({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
    required this.onChangePriority,
  });

  Color _priorityColor(TodoPriority p) {
    switch (p) {
      case TodoPriority.high:
        return Colors.red;
      case TodoPriority.medium:
        return Colors.orange;
      case TodoPriority.low:
      return Colors.green;
    }
  }

  String _priorityText(TodoPriority p) {
    switch (p) {
      case TodoPriority.high:
        return 'High';
      case TodoPriority.medium:
        return 'Medium';
      case TodoPriority.low:
      return 'Low';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(value: todo.isDone, onChanged: (_) => onToggle()),
      title: Text(
        todo.title,
        style: TextStyle(
          decoration: todo.isDone ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Row(
        children: [
          if (todo.isDone)
            Chip(
              label: Text(
                _priorityText(todo.priority),
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.grey,
            )
          else
            PopupMenuButton<TodoPriority>(
              initialValue: todo.priority,
              onSelected: onChangePriority,
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: TodoPriority.low,
                  child: Text('Low'),
                ),
                PopupMenuItem(
                  value: TodoPriority.medium,
                  child: Text('Medium'),
                ),
                PopupMenuItem(
                  value: TodoPriority.high,
                  child: Text('High'),
                ),
              ],
              child: Chip(
                label: Text(
                  _priorityText(todo.priority),
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: _priorityColor(todo.priority),
              ),
            ),
        ],
      ),

      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
        if (todo.isDone)
            IconButton(icon: const Icon(Icons.edit), onPressed: null,)
          else
            IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
