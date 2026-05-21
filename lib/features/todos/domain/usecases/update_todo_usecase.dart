import 'package:core/core.dart';
import 'package:flutter_clean_architecture/features/todos/domain/entities/todo.dart';
import 'package:flutter_clean_architecture/features/todos/domain/repositories/todo_repository.dart';
import 'package:fpdart/fpdart.dart';

class UpdateTodoUsecase {
  const UpdateTodoUsecase(this._repository);

  final TodoRepository _repository;

  TaskEither<Failure, Todo> call(Todo todo) => _repository.updateTodo(todo);
}
