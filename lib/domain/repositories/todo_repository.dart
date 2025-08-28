import 'package:fpdart/fpdart.dart';
import 'package:todo/core/error/failures.dart';
import 'package:todo/data/models/todo_model.dart';

import '../entities/todo_entity.dart';

abstract interface class TodoRepository {
  Future<Either<Failure, List<TodoModel>>> getAllTodos();

  Future<Either<Failure, bool>> addTodo(TodoModel todo);

  Future<Either<Failure, bool>> updateTodo(TodoModel todo);

  Future<Either<Failure, bool>> deleteTodo(String id);

  Future<Either<Failure, bool>> markCompleted(String id);
}
