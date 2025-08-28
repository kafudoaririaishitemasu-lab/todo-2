import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/todo_model.dart';
import 'todo_remote_datasource.dart';

class TodoRemoteDataSourceImpl implements TodoRemoteDataSource {
  final SupabaseClient client;

  TodoRemoteDataSourceImpl(this.client);

  @override
  Future<List<TodoModel>> getAllTodos() async {
    final response = await client.from('todos').select('*').order('due_datetime', ascending: true);
    return (response as List).map((e) => TodoModel.fromJson(e)).toList();
  }

  @override
  Future<bool> addTodo(TodoModel todo) async {
    //await client.from('todos').insert(todo.toJson());
    return true;
  }

  @override
  Future<bool> updateTodo(TodoModel todo) async {
   // await client.from('todos').update(todo.toJson()).eq('id', todo.id);
    return true;
  }

  @override
  Future<bool> deleteTodo(String id) async {
    await client.from('todos').delete().eq('id', id);
    return true;
  }

  @override
  Future<bool> markCompleted(String id) async {
    await client.from('todos').update({'is_completed': true}).eq('id', id);
    return true;
  }
}