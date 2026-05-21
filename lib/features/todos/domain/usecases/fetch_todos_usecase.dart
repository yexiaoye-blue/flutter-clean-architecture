import 'package:core/core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_clean_architecture/features/todos/domain/entities/todo.dart';
import 'package:flutter_clean_architecture/features/todos/domain/repositories/todo_repository.dart';

class FetchTodosUsecase {
  const FetchTodosUsecase(this._repository);

  final TodoRepository _repository;

  TaskEither<Failure, List<Todo>> call() => _repository.todos();
}
