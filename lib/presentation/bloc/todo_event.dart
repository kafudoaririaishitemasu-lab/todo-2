part of 'todo_bloc.dart';

@immutable
//sealed class TodoEvent {}

abstract class TodoEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class TodosLoadEvent extends TodoEvent {}

class TodoAddEvent extends TodoEvent {
  final TodoModel todo;

  TodoAddEvent(this.todo);

  @override
  List<Object?> get props => [todo];
}

class TodoUpdateEvent extends TodoEvent {
  final TodoModel todo;

  TodoUpdateEvent(this.todo);

  @override
  List<Object?> get props => [todo];
}

class TodoDeleteEvent extends TodoEvent {
  final String id;

  TodoDeleteEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class TodoMarkCompletedEvent extends TodoEvent {
  final String id;

  TodoMarkCompletedEvent(this.id);

  @override
  List<Object?> get props => [id];
}
