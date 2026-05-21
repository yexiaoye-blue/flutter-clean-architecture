import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_clean_architecture/features/todos/domain/failures/todo_failure.dart';

part 'add_todo_failure.freezed.dart';

const String kAddTodoFailureMessage =
    'Failed to add the todo, Please try again.';

@freezed
abstract class AddTodoFailure with _$AddTodoFailure implements TodoFailure {
  const AddTodoFailure._();
  const factory AddTodoFailure({
    @Default(kAddTodoFailureMessage) String message,
  }) = _AddTodoFailure;
}
