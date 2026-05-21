import 'package:flutter_clean_architecture/features/todos/data/models/todo_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo_response.freezed.dart';
part 'todo_response.g.dart';

@freezed
abstract class TodoResponse with _$TodoResponse {
  const factory TodoResponse({
    required List<TodoModel> todos,
    required int total,
    required int skip,
    required int limit,
  }) = _TodoResponse;

  factory TodoResponse.fromJson(Map<String, dynamic> json) =>
      _$TodoResponseFromJson(json);
}
