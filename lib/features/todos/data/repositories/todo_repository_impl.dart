import 'package:core/core.dart';
import 'package:flutter_clean_architecture/features/todos/data/datasources/remote/todo_data_source.dart';
import 'package:flutter_clean_architecture/features/todos/data/mappers/todo_mapper.dart';
import 'package:flutter_clean_architecture/features/todos/data/models/todo_model.dart';
import 'package:flutter_clean_architecture/features/todos/domain/entities/todo.dart';
import 'package:flutter_clean_architecture/features/todos/domain/repositories/todo_repository.dart';
import 'package:fpdart/fpdart.dart';

class TodoRepositoryImpl implements TodoRepository {
  TodoRepositoryImpl({required this.dataSource});

  final TodoRemoteDataSource dataSource;

  @override
  TaskEither<Failure, List<Todo>> todos() {
    return TaskEither.tryCatch(
      dataSource.todos,
      (error, stack) {
        if (error is AppException) {
          return ErrorMapper.fromExceptionToFailure(error);
        }
        return const UnexpectedFailure();
        // return const GetFailure();
      },
    ).map(
      (response) => response.todos.map(TodoMapper.fromModelToEntity).toList(),
    );
  }

  @override
  TaskEither<Failure, Unit> addTodo(Todo todo) {
    final todoModel = TodoMapper.fromEntityToModel(todo);

    return TaskEither<Failure, void>.tryCatch(
      () async => dataSource.addTodo(todoModel),
      (error, stackTrace) => const AddFailure(),
    ).map((r) => unit);
  }

  @override
  TaskEither<Failure, Unit> deleteTodo(int id) {
    return TaskEither<Failure, void>.tryCatch(
      () => dataSource.deleteTodo(id),
      (error, stack) {
        if (error is AppException) {
          return ErrorMapper.fromExceptionToFailure(error);
        }
        return const UnexpectedFailure();
        // return const DeleteFailure();
      },
    ).map((r) => unit);
  }

  @override
  TaskEither<Failure, Todo> updateTodo(Todo todo) {
    final todoModel = TodoMapper.fromEntityToModel(todo);

    return TaskEither<Failure, TodoModel>.tryCatch(
      () async =>
          dataSource.updateTodo(todoModel.id, todoModel.toJson()..remove('id')),
      (error, stack) {
        if (error is AppException) {
          return ErrorMapper.fromExceptionToFailure(error);
        }
        return const UnexpectedFailure();
        // return const EditFailure();
      },
    ).map(TodoMapper.fromModelToEntity);
  }
}
