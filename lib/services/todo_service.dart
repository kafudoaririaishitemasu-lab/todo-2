import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/models/todo_model.dart';

class TodoService {
  final _client = Supabase.instance.client;

  Future<List<TodoModel>> getTodos(String userId) async {
    final res = await _client
        .from('todos')
        .select()
        .eq('user_id', userId)
        .order('date_time', ascending: true);
    return (res as List).map((e) => TodoModel.fromJson(e)).toList();
  }

  Future<void> addTodo(String userId, TodoModel todo) async {
    await _client.from('todos').insert(todo.toJson(userId));
  }

  Future<void> updateTodo(String id, TodoModel todo) async {
    await _client.from('todos').update({
      'title': todo.title,
      'description': todo.description,
      'date_time': todo.dateTime.toIso8601String(),
      'is_completed': todo.isCompleted,
    }).eq('id', id);
  }

  Future<void> markCompleted(String id) async {
    await _client.from('todos').update({'is_completed': true}).eq('id', id);
  }
}
