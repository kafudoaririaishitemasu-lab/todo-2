import 'package:fpdart/fpdart.dart';
import 'package:todo/data/models/todo_model.dart';

import '../../core/error/failures.dart';
import '../../core/usecase/usecase.dart';
import '../repositories/todo_repository.dart';

class UpdateTodo implements UseCase<bool, UpdateTodoParam> {
  final TodoRepository repository;
  UpdateTodo(this.repository);

  @override
  Future<Either<Failure, bool>> call(UpdateTodoParam params) async {
    return await repository.updateTodo(params.todo);
  }
}

class UpdateTodoParam {
  final TodoModel todo;
  UpdateTodoParam({required this.todo});
}