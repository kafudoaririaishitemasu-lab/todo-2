// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:todo/screens/update_todo_screen.dart';
import '../data/models/todo_model.dart';
import '../services/todo_service.dart';
import '../utils/device_id.dart';
import 'create_todo_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TodoService _service = TodoService();
  List<TodoModel> _todos = [];
  List<TodoModel> _filtered = [];
  String _searchQuery = '';
  String _userId = '';

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    final userId = await DeviceId.getUserId();
    final todos = await _service.getTodos(userId);
    setState(() {
      _userId = userId;
      _todos = todos;
      _filtered = todos;
    });
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
      _filtered = _todos.where((todo) {
        return todo.title.toLowerCase().contains(value.toLowerCase()) ||
            todo.description.toLowerCase().contains(value.toLowerCase());
      }).toList();
    });
  }

  void _navigateToUpdate(TodoModel todo) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UpdateTodoScreen(todo: todo),
      ),
    );
    _loadTodos();
  }

  void _markCompleted(String id) async {
    await _service.markCompleted(id);
    _loadTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Todos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadTodos,
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CreateTodoScreen(userId: _userId)),
          );
          _loadTodos();
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search todos...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: _onSearchChanged,
            ),
          ),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('No todos found.'))
                : ListView.builder(
              itemCount: _filtered.length,
              itemBuilder: (context, index) {
                final todo = _filtered[index];
                final dateFormatted =
                DateFormat('dd/MM/yyyy hh:mm a').format(todo.dateTime);
                return ListTile(
                  title: Text(todo.title),
                  subtitle: Text('${todo.description}\n$dateFormatted'),
                  isThreeLine: true,
                  leading: Icon(
                    todo.isCompleted ? Icons.check_circle : Icons.access_time,
                    color: todo.isCompleted ? Colors.green : Colors.orange,
                  ),
                  trailing: !todo.isCompleted
                      ? IconButton(
                    icon: const Icon(Icons.done),
                    onPressed: () => _markCompleted(todo.id),
                  )
                      : null,
                  onTap: () => _navigateToUpdate(todo),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
