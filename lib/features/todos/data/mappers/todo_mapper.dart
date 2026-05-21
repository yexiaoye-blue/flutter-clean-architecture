import 'package:flutter_clean_architecture/features/todos/data/models/todo_model.dart';
import 'package:flutter_clean_architecture/features/todos/domain/entities/todo.dart';

abstract class TodoMapper {
  const TodoMapper._();

  static TodoModel fromEntityToModel(Todo todo) => TodoModel(
    id: todo.id,
    todo: todo.todo,
    completed: todo.completed,
    userId: todo.userId,
  );

  static Todo fromModelToEntity(TodoModel todoModel) => Todo(
    id: todoModel.id,
    todo: todoModel.todo,
    completed: todoModel.completed,
    userId: todoModel.userId,
  );
}
