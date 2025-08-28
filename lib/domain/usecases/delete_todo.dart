import 'package:fpdart/fpdart.dart';
import 'package:todo/core/usecase/usecase.dart';

import '../../core/error/failures.dart';
import '../repositories/todo_repository.dart';

class DeleteTodo implements UseCase<bool, DeleteTodoParam> {
  final TodoRepository repository;
  DeleteTodo(this.repository);

  @override
  Future<Either<Failure, bool>> call(DeleteTodoParam params) async {
   return await repository.deleteTodo(params.id);
  }
}

class DeleteTodoParam {
  final String id;
  DeleteTodoParam({required this.id});
}