import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_todo/bloc/event_bloc.dart';
import 'package:flutter_todo/bloc/state_bloc.dart';
import 'package:flutter_todo/bloc/todo_bloc.dart';
import '../widgets/add_todo_field.dart';
import '../widgets/todo_tile.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  void _showEditDialog(BuildContext context, String id, String currentTitle) {
    final TextEditingController controller =
        TextEditingController(text: currentTitle);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit Task'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Task Title',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final newTitle = controller.text.trim();
                if (newTitle.isNotEmpty) {
                  context
                      .read<TodoBloc>()
                      .add(EditTodo(id: id, newTitle: newTitle));
                }
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: const Text('My ToDo List'),
      centerTitle: true,
      actions: [
        IconButton(
          tooltip: 'Sort',
          icon: const Icon(Icons.sort),
          onPressed: () {
            context.read<TodoBloc>().add(SortTodos());
          },
        ),
        IconButton(
          tooltip: 'Clear completed',
          icon: const Icon(Icons.cleaning_services_outlined),
          onPressed: () {
            context.read<TodoBloc>().add(ClearCompleted());
          },
        ),
      ],
    ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            AddTodoField(
              onAdd: (title) {
                context.read<TodoBloc>().add(AddTodo(title));
              },
            ),
            const SizedBox(height: 12),
            Expanded(
              child: BlocListener<TodoBloc, TodoState>(
                listener: (context, state) {
                  if (state.errorMessage != null) {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Operation Failed"),
                        content: Text(state.errorMessage!),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("OK"),
                          )
                        ],
                      ),
                    );
                  }
                },
                child: BlocBuilder<TodoBloc, TodoState>(
                  builder: (context, state) {
                    if (state.todos.isEmpty) {
                      return const Center(
                        child: Text(
                          'good job! no tasks for today ✅',
                          style: TextStyle(fontSize: 16),
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: state.todos.length,
                      itemBuilder: (context, index) {
                        final todo = state.todos[index];
                        return TodoTile(
                          todo: todo,
                          onToggle: () {
                            context.read<TodoBloc>().add(ToggleTodo(todo.id));
                          },
                          onDelete: () {
                            context.read<TodoBloc>().add(DeleteTodo(todo.id));
                          },
                          onEdit: () {
                            _showEditDialog(context, todo.id, todo.title);
                          },
                          onChangePriority: (newPriority) {
                            context.read<TodoBloc>().add(
                                  ChangePriority(
                                    id: todo.id,
                                    priority: newPriority,
                                  ),
                                );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
