import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:todo/core/error/failures.dart';
import 'package:todo/core/network/connection_checker.dart';

import '../../core/error/exceptions.dart';
import '../../domain/entities/todo_entity.dart';
import '../../domain/repositories/todo_repository.dart';
import '../data_sources/todo_remote_datasource.dart';
import '../models/todo_model.dart';


class TodoRepositoryImpl implements TodoRepository {
  final ConnectionChecker connectionChecker;
  final TodoRemoteDataSource remoteDataSource;

  TodoRepositoryImpl(this.remoteDataSource, this.connectionChecker);

  @override
  Future<Either<Failure, bool>> addTodo(TodoModel todo) async{
    try{
      if(!await (connectionChecker.isConnected)){
        return left(Failure('No Internet Connection'));
      }
      final response = await remoteDataSource.addTodo(todo);
      return right(response);
    }on ServerException catch(e){
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteTodo(String id) async{
    try{
      if(!await (connectionChecker.isConnected)){
        return left(Failure('No Internet Connection'));
      }
      final response = await remoteDataSource.deleteTodo(id);
      return right(response);
    }on ServerException catch(e){
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<TodoModel>>> getAllTodos() async{
    try{
      if(!await (connectionChecker.isConnected)){
        return left(Failure('No Internet Connection'));
      }
      final response = await remoteDataSource.getAllTodos();
      return right(response);
    }on ServerException catch(e){
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> markCompleted(String id) async{
    try{
      if(!await (connectionChecker.isConnected)){
        return left(Failure('No Internet Connection'));
      }
      final response = await remoteDataSource.markCompleted(id);
      return right(response);
    }on ServerException catch(e){
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> updateTodo(TodoModel todo) async{
    try{
      if(!await (connectionChecker.isConnected)){
        return left(Failure('No Internet Connection'));
      }
      final response = await remoteDataSource.addTodo(todo);
      return right(response);
    }on ServerException catch(e){
      return left(Failure(e.message));
    }
  }
}
