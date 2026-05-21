import 'dart:async';

import 'package:core/core.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/todos/domain/entities/todo.dart';
import 'package:flutter_clean_architecture/features/todos/domain/usecases/add_todo_usecase.dart';
import 'package:flutter_clean_architecture/features/todos/domain/usecases/delete_todo_usecase.dart';
import 'package:flutter_clean_architecture/features/todos/domain/usecases/fetch_todos_usecase.dart';
import 'package:flutter_clean_architecture/features/todos/domain/usecases/update_todo_usecase.dart';

part 'todos_event.dart';
part 'todos_state.dart';

class TodosBloc extends Bloc<TodosEvent, TodosState> {
  TodosBloc({
    required FetchTodosUsecase fetchTodoUsecase,
    required AddTodoUsecase addTodoUsecase,
    required DeleteTodoUsecase deleteTodoUsecase,
    required UpdateTodoUsecase updateTodoUsecase,
  }) : _fetchTodosUsecase = fetchTodoUsecase,
       _addTodoUsecase = addTodoUsecase,
       _deleteTodoUsecase = deleteTodoUsecase,
       _updateTodoUsecase = updateTodoUsecase,
       super(const TodosState()) {
    on<TodosRequested>(_onTodosRequested);
    on<TodosItemAdded>(_onTodosItemAdded);
    on<TodosItemDeleted>(_onTodosItemDeleted);
    on<TodosItemUpdated>(_onTodosItemUpdated);
  }

  /// 这个可以用于 refresh
  final FetchTodosUsecase _fetchTodosUsecase;
  final AddTodoUsecase _addTodoUsecase;
  final DeleteTodoUsecase _deleteTodoUsecase;
  final UpdateTodoUsecase _updateTodoUsecase;

  Future<void> _onTodosRequested(
    TodosRequested event,
    Emitter<TodosState> emit,
  ) async {
    emit(state.copyWith(status: .loading));
    final result = await _fetchTodosUsecase().run();
    result.match(
      (failure) =>
          emit(state.copyWith(status: .failure, failure: () => failure)),
      (todos) => emit(state.copyWith(status: .success, todos: todos)),
    );
  }

  FutureOr<void> _onTodosItemAdded(
    TodosItemAdded event,
    Emitter<TodosState> emit,
  ) async {
    emit(state.copyWith(status: .loading));
    final result = await _addTodoUsecase(event.todo).run();
    result.match(
      (failure) =>
          emit(state.copyWith(status: .failure, failure: () => failure)),
      (_) => add(const TodosRequested()),
    );
  }

  FutureOr<void> _onTodosItemDeleted(
    TodosItemDeleted event,
    Emitter<TodosState> emit,
  ) async {
    emit(state.copyWith(status: .loading));
    final result = await _deleteTodoUsecase(event.todo.id).run();
    result.match(
      (_) => emit(state.copyWith(status: .failure)),
      (_) => add(const TodosRequested()),
    );
  }

  FutureOr<void> _onTodosItemUpdated(
    TodosItemUpdated event,
    Emitter<TodosState> emit,
  ) async {
    emit(state.copyWith(status: .loading));
    final result = await _updateTodoUsecase(event.todo).run();
    result.match(
      (_) => emit(state.copyWith(status: .failure)),
      (_) => emit(state.copyWith(status: .success)),
    );
  }
}
