part of 'todos_bloc.dart';

abstract class TodosEvent extends Equatable {
  const TodosEvent();

  @override
  List<Object> get props => [];
}

final class TodosRequested extends TodosEvent {
  const TodosRequested();
}

final class TodosItemDeleted extends TodosEvent {
  const TodosItemDeleted(this.todo);
  final Todo todo;
  @override
  List<Object> get props => [todo];
}

final class TodosItemAdded extends TodosEvent {
  const TodosItemAdded(this.todo);
  final Todo todo;
  @override
  List<Object> get props => [todo];
}

final class TodosItemUpdated extends TodosEvent {
  const TodosItemUpdated(this.todo);
  final Todo todo;
  @override
  List<Object> get props => [todo];
}
