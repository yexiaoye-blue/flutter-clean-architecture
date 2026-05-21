import 'package:core/core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_clean_architecture/features/todos/domain/repositories/todo_repository.dart';

class DeleteTodoUsecase {
  const DeleteTodoUsecase(this._repository);

  final TodoRepository _repository;

  TaskEither<Failure, Unit> call(int id) => _repository.deleteTodo(id);
}
