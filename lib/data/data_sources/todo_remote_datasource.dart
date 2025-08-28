import '../models/todo_model.dart';

abstract class TodoRemoteDataSource {
  Future<List<TodoModel>> getAllTodos();

  Future<bool> addTodo(TodoModel todo);

  Future<bool> updateTodo(TodoModel todo);

  Future<bool> deleteTodo(String id);

  Future<bool> markCompleted(String id);
}
