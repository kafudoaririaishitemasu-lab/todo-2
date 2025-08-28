import 'package:fpdart/fpdart.dart';

import '../../core/error/failures.dart';
import '../../core/usecase/usecase.dart';
import '../repositories/todo_repository.dart';

class MarkCompleted implements UseCase<bool, MarkCompletedParam> {
  final TodoRepository repository;
  MarkCompleted(this.repository);

  @override
  Future<Either<Failure, bool>> call(MarkCompletedParam params) async {
    return await repository.markCompleted(params.id);
  }
}

class MarkCompletedParam {
  final String id;
  MarkCompletedParam({required this.id});
}