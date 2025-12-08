import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_todo/bloc/event_bloc.dart';
import 'package:flutter_todo/bloc/state_bloc.dart';
import 'package:flutter_todo/bloc/todo_bloc.dart';
import '../widgets/add_todo_field.dart';
import '../widgets/todo_tile.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My ToDo List'),
        centerTitle: true,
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
              child: BlocBuilder<TodoBloc, TodoState>(
                builder: (context, state) {
                  if (state.todos.isEmpty) {
                    return const Center(
                      child: Text(
                        'No tasks yet. Add one!',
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
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
