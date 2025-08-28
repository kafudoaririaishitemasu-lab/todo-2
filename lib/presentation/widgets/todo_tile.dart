import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/presentation/pages/add_edit_todo_page.dart';
import '../../domain/entities/todo_entity.dart';
import '../bloc/todo_bloc.dart';

class TodoTile extends StatelessWidget {
  final TodoEntity todo;

  const TodoTile({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(
          todo.title,
          style: TextStyle(
            decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          'Due: ${todo.dateTime}',
          style: TextStyle(
            color: todo.isCompleted ? Colors.grey : Colors.black54,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!todo.isCompleted)
              IconButton(
                icon: const Icon(Icons.check),
                onPressed: () {
                  context.read<TodoBloc>().add(TodoMarkCompletedEvent(todo.id));
                },
              ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                context.read<TodoBloc>().add(TodoDeleteEvent(todo.id));
              },
            ),
          ],
        ),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AddEditTodoPage()));
        },
      ),
    );
  }
}
