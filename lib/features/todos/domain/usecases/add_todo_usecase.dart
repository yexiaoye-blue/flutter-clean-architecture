import 'package:core/core.dart';
import 'package:flutter_clean_architecture/features/todos/domain/entities/todo.dart';
import 'package:flutter_clean_architecture/features/todos/domain/repositories/todo_repository.dart';
import 'package:fpdart/fpdart.dart';

class AddTodoUsecase {
  const AddTodoUsecase(this._repository);

  final TodoRepository _repository;

  TaskEither<Failure, Unit> call(Todo todo) {
    /// Business check
    if (todo.todo.contains('xxx')) {
      return TaskEither.left(const InvalidArgumentsFailure());
    }
    return _repository.addTodo(todo);
  }
}
