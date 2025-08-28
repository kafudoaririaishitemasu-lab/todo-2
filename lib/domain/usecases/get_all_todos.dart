// import 'package:fpdart/fpdart.dart';
//
// import '../../core/error/failures.dart';
// import '../../core/usecase/usecase.dart';
// import '../entities/todo_entity.dart';
// import '../repositories/todo_repository.dart';
//
// class GetAllTodos implements UseCase<List<TodoEntity>, NoParams> {
//   final TodoRepository repository;
//   GetAllTodos(this.repository);
//
//   @override
//   Future<Either<Failure, List<TodoEntity>>> call(NoParams param) async {
//     return await repository.getAllTodos();
//   }
// }