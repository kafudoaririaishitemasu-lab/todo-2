import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/core/usecase/usecase.dart';
import 'package:todo/data/models/todo_model.dart';
import 'package:todo/domain/usecases/add_todo.dart';
import 'package:todo/domain/usecases/delete_todo.dart';
import 'package:todo/domain/usecases/update_todo.dart';
import '../../domain/entities/todo_entity.dart';
import '../../domain/usecases/get_all_todos.dart';
import '../../domain/usecases/mark_completed.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
 // final GetAllTodos getAllTodos;
  final AddTodo addTodo;
  final UpdateTodo updateTodo;
  final DeleteTodo deleteTodo;
  final MarkCompleted markCompleted;

  TodoBloc({
   // required this.getAllTodos,
    required this.addTodo,
    required this.updateTodo,
    required this.deleteTodo,
    required this.markCompleted,
  }) : super(TodoInitial()) {
    on<TodosLoadEvent>(_onLoadTodos);
    on<TodoAddEvent>(_onAddTodo);
    on<TodoUpdateEvent>(_onUpdateTodo);
    on<TodoDeleteEvent>(_onDeleteTodo);
    on<TodoMarkCompletedEvent>(_onMarkTodoCompleted);
  }

  void _onLoadTodos(TodosLoadEvent event, Emitter<TodoState> emit) async{
    // final res = await getAllTodos(NoParams());
    // res.fold(
    //       (failure) => emit(TodoError(failure.message)),
    //       (todos) => emit(TodoLoaded(todos)),
    // );
  }

  void _onAddTodo(TodoAddEvent event, Emitter<TodoState> emit) async{
    // final res = await addTodo(AddTodoParam(todo: event.todo));
    // res.fold(
    //       (failure) => emit(TodoError(failure.message)),
    //       (_) async {
    //     final res = await getAllTodos(NoParams());
    //     res.fold(
    //           (failure) => emit(TodoError(failure.message)),
    //           (todos) => emit(TodoLoaded(todos)),
    //     );
    //   },
    // );
  }

  void _onUpdateTodo(TodoUpdateEvent event, Emitter<TodoState> emit) async{
    // final res = await updateTodo(UpdateTodoParam(todo: event.todo));
    // res.fold(
    //       (failure) => emit(TodoError(failure.message)),
    //       (_) async {
    //     final res = await getAllTodos(NoParams());
    //     res.fold(
    //           (failure) => emit(TodoError(failure.message)),
    //           (todos) => emit(TodoLoaded(todos)),
    //     );
    //   },
    // );
  }

  void _onDeleteTodo(TodoDeleteEvent event, Emitter<TodoState> emit) async{
    // final res = await deleteTodo(DeleteTodoParam(id: event.id));
    // res.fold(
    //       (failure) => emit(TodoError(failure.message)),
    //       (_) async {
    //     final res = await getAllTodos(NoParams());
    //     res.fold(
    //           (failure) => emit(TodoError(failure.message)),
    //           (todos) => emit(TodoLoaded(todos)),
    //     );
    //   },
    // );
  }

  void _onMarkTodoCompleted(TodoMarkCompletedEvent event, Emitter<TodoState> emit) async{
    // final res = await markCompleted(MarkCompletedParam(id: event.id));
    // res.fold(
    //       (failure) => emit(TodoError(failure.message)),
    //       (_) async {
    //     final res = await getAllTodos(NoParams());
    //     res.fold(
    //           (failure) => emit(TodoError(failure.message)),
    //           (todos) => emit(TodoLoaded(todos)),
    //     );
    //   },
    // );
  }
}
