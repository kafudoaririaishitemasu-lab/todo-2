import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/todo_entity.dart';
import '../../data/models/todo_model.dart';
import '../bloc/todo_bloc.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

class AddEditTodoPage extends StatefulWidget {
  final TodoEntity? todo;

  const AddEditTodoPage({super.key, this.todo});

  @override
  State<AddEditTodoPage> createState() => _AddEditTodoPageState();
}

class _AddEditTodoPageState extends State<AddEditTodoPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  DateTime? _selectedDateTime;

  @override
  void initState() {
    super.initState();
    if (widget.todo != null) {
      _titleController.text = widget.todo!.title;
      _descController.text = widget.todo!.description;
      _selectedDateTime = widget.todo!.dateTime;
    }
  }

  void _pickDateTime() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );

    if (date != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDateTime ?? now),
      );

      if (time != null) {
        setState(() {
          _selectedDateTime = DateTime(
            date.year, date.month, date.day, time.hour, time.minute,
          );
        });
      }
    }
  }

  void _saveTodo() {
    // if (_formKey.currentState!.validate() && _selectedDateTime != null) {
    //   final newTodo = TodoModel(
    //     id: widget.todo?.id ?? const Uuid().v4(),
    //     title: _titleController.text,
    //     description: _descController.text,
    //     dueDateTime: _selectedDateTime!,
    //     isCompleted: widget.todo?.isCompleted ?? false,
    //     createdAt: widget.todo?.createdAt ?? DateTime.now(),
    //   );
    //
    //   if (widget.todo == null) {
    //     context.read<TodoBloc>().add(TodoAddEvent(newTodo));
    //   } else {
    //     context.read<TodoBloc>().add(TodoUpdateEvent(newTodo));
    //   }
    //
    //   Navigator.pop(context);
    // }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.todo != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Todo' : 'Add Todo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) => value!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              ListTile(
                title: Text(_selectedDateTime == null
                    ? 'Select Date & Time'
                    : 'Due: ${DateFormat.yMd().add_jm().format(_selectedDateTime!)}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickDateTime,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveTodo,
                child: Text(isEdit ? 'Update' : 'Create'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
