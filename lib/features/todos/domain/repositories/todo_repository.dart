import 'package:core/core.dart';
import 'package:flutter_clean_architecture/features/todos/domain/entities/todo.dart';
import 'package:fpdart/fpdart.dart';

abstract class TodoRepository {
  TaskEither<Failure, List<Todo>> todos();
  TaskEither<Failure, Unit> addTodo(Todo todo);
  TaskEither<Failure, Todo> updateTodo(Todo todo);
  TaskEither<Failure, Unit> deleteTodo(int id);
}
